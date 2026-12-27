---
name: 'Separating graphs through points that reach zero'
status: lean
lean: TopologyByExample.RealJuliaStrip.exists_separator_of_hits_zero
order: 5
---
## Statement

Allow also $L=0$ in the definition of $S_L$.
Let $p=(b,x)\in S_L$ with $f_b^n(x)=0$ for some $n\ge0$.
There is a continuous $g:\mathbb R\to\mathbb R$ whose graph
meets $S_L$ exactly at $p$.

## Proof

Since the orbit of $0$ is bounded, $b$ belongs to the
[Mandelbrot set](../../mandelbrot-set/index.md). Its
[real trace](../../mandelbrot-set/results/real-trace.md) forces $b=-2$.

Start at $0$ and take $n$ successive real inverse branches
$y\mapsto\pm\sqrt{y-c}$, choosing each sign to recover the given
finite orbit backwards at $c=-2$. For $c\le-2$, let $\beta$ be the
positive fixed point of $f_c$. Then $\beta\ge2$ and
$-c=\beta^2-\beta\ge\beta$. Thus $|y|\le\beta$ gives
$0\le y-c\le\beta^2$. All the square roots exist and remain in
$[-\beta,\beta]$. This gives a continuous $g$ on the ray with
$g(-2)=x$ and $f_c^n(g(c))=0$. Extend it constantly to the right.
For $c<-2$ the orbit of $0$ escapes, so $(c,g(c))$ lies outside the strip. $\blacksquare$
