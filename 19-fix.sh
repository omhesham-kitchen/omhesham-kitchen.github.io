#!/bin/bash
set -e
cd /workspaces/omhesham-kitchen.github.io
git pull -q --rebase
cd img
mv -f 1-koshary-74ac4874.jpg koshary.jpg
mv -f 2-mahshi-waraq-enab-fda0e4b6.jpg mahshi-waraq-enab.jpg
mv -f 3-khaliyat-nahl-9c2901e4.jpg khaliyat-nahl.jpg
mv -f 4-bent-elsahn-f2dd5e10.jpg bent-elsahn.jpg
mv -f 5-bastel-ca3023ec.jpg bastel.jpg
mv -f 6-mpizza-9bb26381.jpg mpizza.jpg
mv -f 7-macaroni-bechamel-e8a8f8e0.jpg macaroni-bechamel.jpg
mv -f 8-loqaimat-a8ce099b.jpg loqaimat.jpg
mv -f 9-musaqa-75cf7464.jpg musaqa.jpg
mv -f 10-basbousa-qishta-2e6deaa2.jpg basbousa-qishta.jpg
mv -f 11-pineapple-cake-84ae96e3.jpg pineapple-cake.jpg
mv -f 12-juice-orange-886aede4.jpg juice-orange.jpg
mv -f 13-juice-mango-6f862b35.jpg juice-mango.jpg
mv -f 14-juice-apple-a11ad64e.jpg juice-apple.jpg
mv -f 15-juice-guava-f974afc2.jpg juice-guava.jpg
mv -f 16-juice-strawberry-901464b3.jpg juice-strawberry.jpg
mv -f 17-juice-mixed-44a0a4f4.jpg juice-mixed.jpg
mv -f 18-juice-araisy-10bd58cb.jpg juice-araisy.jpg
cd ..
sed -i -e "s|img/1-image-79278768.png|img/koshary.jpg|g" -e "s|img/2-image-25a2e6c0.png|img/mahshi-waraq-enab.jpg|g" -e "s|img/3-image-c6d0412f.png|img/khaliyat-nahl.jpg|g" -e "s|img/2-bent_elsahn-35cc3dc0.jpg|img/bent-elsahn.jpg|g" -e "s|img/1-d_bastel-51eafec1.jpg|img/bastel.jpg|g" -e "s|img/2-d_mpizza-4714f4d6.jpg|img/mpizza.jpg|g" -e "s|img/10-loqaimat.jpg|img/loqaimat.jpg|g" -e "s|img/11-musaqa.jpg|img/musaqa.jpg|g" -e "s|img/12-basbousa-qishta.jpg|img/basbousa-qishta.jpg|g" -e "s|img/16-pineapple-cake.jpg|img/pineapple-cake.jpg|g" -e "s|img/juice-orange.png|img/juice-orange.jpg|g" -e "s|img/juice-mango.png|img/juice-mango.jpg|g" -e "s|img/juice-apple.png|img/juice-apple.jpg|g" -e "s|img/juice-guava.png|img/juice-guava.jpg|g" -e "s|img/juice-strawberry.png|img/juice-strawberry.jpg|g" -e "s|img/juice-mixed.png|img/juice-mixed.jpg|g" -e "s|img/juice-araisy.png|img/juice-araisy.jpg|g" index.html
cd img
git rm -q 1-image-79278768.png 2-image-25a2e6c0.png 3-image-c6d0412f.png 2-bent_elsahn-35cc3dc0.jpg 1-d_bastel-51eafec1.jpg 2-d_mpizza-4714f4d6.jpg 10-loqaimat.jpg 11-musaqa.jpg 12-basbousa-qishta.jpg 16-pineapple-cake.jpg juice-orange.png juice-mango.png juice-apple.png juice-guava.png juice-strawberry.png juice-mixed.png juice-araisy.png
cd ..
grep -o "img/[A-Za-z0-9_.-]*" index.html | sort -u
git add -A
git commit -q -m "Use compressed 1200x900 images and update paths"
git push origin main
echo DONE
git log --oneline -1
