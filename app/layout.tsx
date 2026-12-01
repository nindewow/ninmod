import './style.css';
import type {Metadata,Viewport} from 'next';
export const metadata:Metadata={title:'NinMod',description:'Private moderation workspace',manifest:'/manifest.webmanifest',icons:{icon:'/icon.svg',apple:'/apple-touch-icon.png'},appleWebApp:{capable:true,statusBarStyle:'black-translucent'}};
export const viewport:Viewport={themeColor:'#14121c',width:'device-width',initialScale:1};
export default function Layout({children}:{children:React.ReactNode}){return <html lang="en"><body>{children}</body></html>}
