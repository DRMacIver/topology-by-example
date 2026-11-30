---
value: false
status: lean
lean: TopologyByExample.RadialPlane.not_semiregularSpace
---
Let $(m_j)$ enumerate the rationals and let $p_j = (s_j, m_j s_j)$ with
$s_j = 1/((j+1)(1 + |m_j|))$. Then $p_j \to o$, the origin, in the Euclidean plane, and since the
slopes $m_j$ are distinct, each line through $o$ contains at most one $p_j$. As in the proof that
the space is [not Fréchet–Urysohn](frechet-urysohn.md), the set $K = \{p_j\}$ is closed, and it
does not contain $o$. We show that every regular open set $V$ containing $o$ meets $K$, so that no
regular open set lies between $o$ and the open set $\mathbb{R}^2 \setminus K$.

For each slope $m$, the line $t \mapsto (t, mt)$ is [continuous](results/lines-continuous.md), so
there is $k(m) \in \mathbb{N}$ with $(t, mt) \in V$ whenever $|t| < 1/(k(m)+1)$. By the Baire
category theorem for $\mathbb{R}$, some set $\{m : k(m) = k\}$ has closure containing an open
interval $(c, d)$ with $c, d$ rational. Let $\Sigma$ be the Euclidean open sector of points $(x, y)$
with $0 < x < 1/(k+1)$ and $cx < y < dx$. For $(x, y) \in \Sigma$, the slope $y/x$ lies in the
closure of $\{m : k(m) = k\}$, and the vertical line $m \mapsto (x, mx)$ is continuous and maps that
set into $V$; so $(x, y) \in \overline{V}$. As $\Sigma$ is [open](results/finer-than-euclidean.md),
$\Sigma \subseteq \operatorname{int} \overline{V} = V$. Finally some $j > k$ has $m_j \in (c, d)$,
since infinitely many rationals lie there, and then $p_j \in \Sigma \subseteq V$. $\blacksquare$
