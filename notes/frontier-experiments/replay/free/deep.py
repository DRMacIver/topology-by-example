import sys,os
os.chdir('..');sys.path.insert(0,'.')
from ask import run
import numpy as np,csv
a=np.load('caps/1a.npy')
for j,r in enumerate(csv.DictReader(open('free/draws.csv'))):
 if j%5==int(sys.argv[1]):print(j,run(a[int(r['index'])].tolist(),4)[1],flush=True)
