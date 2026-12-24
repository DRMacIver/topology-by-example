from saturate import *
for op,(a,rules) in ops.items():
 if a==2:
  for data in [sorted(set(named)&set(p)),list(p)]:
   x,y=[len(compress(data,rules,'arg'+str(j))) for j in [1,2]]
   print(op,len(data),x,y,x*y)
