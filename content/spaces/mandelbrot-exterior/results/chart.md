---
name: 'The exterior coordinate'
status: lean
lean: TopologyByExample.isExteriorChart_mandelbrotExteriorMap
order: 1
references:
  - {source: kurik-mandelbrot, locator: 'BoettC, parameter uniformisation', note: 'The critical value map and its inverse'}
---
## Statement

Let $\Phi$ be the inverse parameter Böttcher coordinate, obtained by using the
dynamical Böttcher coordinate of the critical value $c$ as the coordinate of $c$.
Then $\Phi$ is a holomorphic bijection from $\{|w|>1\}$ onto $E$ and
$\Phi(w)\to\infty$ as $|w|\to\infty$.

## Proof

Use the Douady–Hubbard uniformisation theorem in its critical value form.
The dynamical coordinate $B_c$ conjugates $f_c$ to squaring near infinity
and satisfies $B_c(z)/z\to1$ there. If the critical point escapes, the
critical value lies above its escape level, where $B_c$ is single valued.
The parameter map $W(c)=B_c(c)$ is holomorphic and
$$
\log|W(c)|=2\lim_{n\to\infty}2^{-n}\log\max(1,|f_c^n(0)|).
$$
The escape rate is continuous and zero on $M$, and $W$ has a simple pole at
infinity. Thus the inverse image of every compact annulus in $|w|>1$ is compact.
The number of inverse images, counted with multiplicities, is locally constant by
properness and the argument principle. It is one near infinity, hence one throughout
the connected target. This gives a holomorphic inverse with the stated limit. $\blacksquare$
