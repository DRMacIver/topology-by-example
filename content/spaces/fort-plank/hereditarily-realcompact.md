---
value: false
status: lean
lean: TopologyByExample.FortPlank.not_hereditary
---
Let $Y=(K\times L)\setminus\{(p,q)\}$. The sequence $(n,q)$ has no
limit in $Y$, since in the Hausdorff product it converges to the
missing corner. Yet every continuous $f:Y\to\mathbb R$ takes this
sequence to a convergent sequence.

Indeed, fix $n$. For each positive integer $k$ only finitely many
$d\in D$ satisfy $|f(n,d)-f(n,q)|\ge 1/k$, by continuity at $(n,q)$.
The union of all these finite sets over $n$ and $k$ is countable.
Choose $d$ outside it. Then
$$
f(n,q)=f(n,d)\longrightarrow f(p,d).
$$

If $Y$ were [realcompact](../../properties/realcompact.md), it would
embed as a closed subspace of a power of the real line. The sequence
would converge in each coordinate, hence in the product. Closedness
would put its limit in the image of $Y$, a contradiction.
$\blacksquare$
