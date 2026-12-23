---
value: true
status: lean
lean: instance
---
Let $f:X\to\mathbb R$ be continuous. The copies $Z^p$ [are strongly connected](../corkscrew-sequences/strongly-connected.md), so $f$ is constant on each $Z^p$.

Let $x,y\in U$ and $\varepsilon>0$. There is a number $L$ such that $|f(u)-f(x)|<\varepsilon$ for all $u\in U$ that agree with $x$ in the first $L$ coordinates, and $|f(u)-f(y)|<\varepsilon$ for all $u\in U$ that agree with $y$ in the first $L$ coordinates. Let $\sigma_0$ and $\sigma_1$ consist of the first $L$ coordinates of $x$ and of $y$, and let $p=(\sigma_0,\sigma_1)$. The points $u^{p,0}_n$ converge to $z^p_0$, so $|f(z^p_0)-f(x)|\le\varepsilon$. In the same way $|f(z^p_1)-f(y)|\le\varepsilon$. Since $f(z^p_0)=f(z^p_1)$, we get $|f(x)-f(y)|\le2\varepsilon$.

So $f$ is constant on $U$. Its value on $Z^p$ is the limit of the values $f(u^{p,0}_n)$, so it is the same constant. $\blacksquare$
