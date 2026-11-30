import PixelLayout from '../layout/PixelLayout'
import { setImage } from '../service/PixelService';
interface Props {
    image?: ImageData;
}
function FizzCanvas({ image }: Props) {
    if (!image)
        return null
    if (image) {
        setImage(image);
        return <PixelLayout width ={image.width} height={image.height} />
    }
    return null;
}

export default FizzCanvas
