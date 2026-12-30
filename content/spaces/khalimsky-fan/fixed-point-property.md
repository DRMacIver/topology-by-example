---
value: true
status: lean
lean: TopologyByExample.KhalimskyFan.fixedPointProperty
---
Let $f$ be a continuous self-map. If $f(\infty)=\infty$ there is nothing
to prove. Otherwise write $f(\infty)=(i,m)$ and put
$$
P_n=\{(i,k):0\le k\le n\}.
$$
The segment $P_n$ is open for even $n$ and closed for odd $n$. Indeed, for
even $n$ the segment contains both neighbours of each of its odd points.
For odd $n$ the complement has this property and contains a tail of
every ray.

The open set $f^{-1}(P_{2m})$ contains $\infty$, so $f(i,n)\in P_n$
for all sufficiently large $n$. Take the least such $n$. If $f(i,n)\ne(i,n)$
then $n>0$ and $(i,n)\in f^{-1}(P_{n-1})$. When $n$ is odd this inverse
image is open, so contains $(i,n-1)$. When $n$ is even it is closed,
and every neighbourhood of $(i,n-1)$ contains $(i,n)$, giving the same
conclusion. This contradicts minimality. $\blacksquare$
