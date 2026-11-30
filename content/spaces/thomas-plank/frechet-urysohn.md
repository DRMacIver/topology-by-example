---
value: true
status: lean
lean: TopologyByExample.ThomasPlank.frechetUrysohnSpace
---
We show that whenever a point $z$ of $D$ lies in the closure of a set $A \subseteq D$, some
sequence of points of $A$ converges to $z$.

*The Fort space on a set $Y$ is Fréchet–Urysohn.* Let $w$ be in the closure of a set $B$. If
$w \in B$, the constant sequence converges to $w$. Otherwise $w$ is not isolated, since
$\{w\}$ would be a neighbourhood of $w$ missing $B$; so it is the added point $\infty$. Then $B$ is infinite: a finite set of points of $Y$ is closed, so it would
be its own closure and would not contain $\infty$. Choose distinct points $b_0, b_1, \dots$ of $B$;
since [every injective sequence converges to $\infty$](../../families/fort-spaces/results/injective-sequences-converge.md),
$b_n \to \infty$.

*Each row and each column is an open copy of a Fort space.* For a natural number $n$ the map
$s \mapsto (s, n)$ is a homeomorphism from $S$ onto the row of $n$, with inverse the first
projection; the row is open in $D$, as the trace of $S \times \{n\}$ and $n$ is isolated. For a
real number $x$ the map $k \mapsto (x, k)$ is a homeomorphism from $[0, \omega]$, the Fort space on
$\mathbb{N}$, onto the column of $x$, which is open in $D$, as $x$ is isolated in $S$.

Now let $z \in \overline{A}$. Every point of $D$ lies in a row (if its second coordinate is a
natural number) or in a column (if it is $(x, \omega)$ with $x$ real, the corner being excluded).
Let $W$ be that open row or column and $h$ the homeomorphism onto it. Every neighbourhood of $z$
meets $A$, hence every neighbourhood of $z$ inside the open set $W$ meets $A \cap W$, so
$h^{-1}(z)$ lies in the closure of $h^{-1}(A \cap W)$. By the first step, some sequence in
$h^{-1}(A \cap W)$ converges to $h^{-1}(z)$, and its image under $h$ is a sequence in $A$
converging to $z$. $\blacksquare$
