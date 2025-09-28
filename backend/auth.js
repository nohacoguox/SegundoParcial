import jwt from 'jsonwebtoken';
export function signToken(payload){const s=process.env.JWT_SECRET;if(!s)throw new Error('JWT_SECRET not set');return jwt.sign(payload,s,{expiresIn:'7d'});}
export function verifyToken(t){const s=process.env.JWT_SECRET;if(!s)throw new Error('JWT_SECRET not set');return jwt.verify(t,s);}
export function authMiddleware(req,res,next){const a=req.headers.authorization||'';const [type,token]=a.split(' ');if(type!=='Bearer'||!token)return res.status(401).json({error:'No autorizado'});try{req.user=verifyToken(token);next();}catch{res.status(401).json({error:'Token inválido'});}}
