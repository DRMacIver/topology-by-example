---
name: An ultrafilter criterion for realcompactness
kind: general
status: lean
lean: TopologyByExample.RealcompactSpace.of_real_ultrafilters
---
## Statement

Let $Y$ be Tychonoff. Suppose that every ultrafilter on $Y$ along which all continuous real-valued functions have finite limits converges to a point of $Y$. Then $Y$ is realcompact.

## Proof

The evaluation map $e:Y\to\mathbb R^{C(Y,\mathbb R)}$ is an embedding: complete regularity supplies the neighbourhoods, and continuous real functions separate distinct points.

Let $z$ belong to the closure of $e(Y)$. The inverse images under $e$ of neighbourhoods of $z$ form a proper filter base. Extend this filter to an ultrafilter $\mathcal U$ on $Y$. For each $f\in C(Y,\mathbb R)$, its values converge along $\mathcal U$ to $z(f)$. By hypothesis $\mathcal U$ converges to some $y\in Y$. Continuity of every $f$ gives $z(f)=f(y)$, so $z=e(y)$. Thus the evaluation image is closed, which proves realcompactness. $\blacksquare$
