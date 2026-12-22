---
value: false
status: lean
lean: TopologyByExample.FiniteSubsetOrder.CountablyClosed.not_compactOpen
---
For $g\in G$ let $\tau_g$ be translation by $g$. Say that $s\in G$ *avoids* $C\subseteq G$ if
$s+c\notin D_{03}$ for every $c\in C$. By the observation in the [description](index.md),
for every countable $C\subseteq G$ there is $s\in G$ that avoids $C$.

*Claim: for each neighbourhood $\mathcal W$ of the identity in the compact-open topology there
is a countable $C\subseteq G$ such that $\tau_s\in\mathcal W$ whenever $s$ avoids $C$.* It
suffices to treat the homeomorphisms $h$ with $h(K)\subseteq U$, where $K\subseteq U$, the set
$K$ is compact and $U$ is open, since finitely many countable sets have countable union. If $K$
is empty there is nothing to prove. Otherwise $U$ is nonempty, and its complement lies in
${\downarrow}N$ for a countable $N$. Let $M$ be the set of minimal points of $K$. It is
[finite](results/compact-minimal.md), and every point of $K$ lies above a member of $M$,
because chains in $X$ are finite. Let $C$ consist of the elements $n'+m'$, where $n'$ and $m'$
are the first coordinates of members $n\in N$ and $m\in M$. Suppose that $s$ avoids $C$ and
$k\in K$. Choose $m\in M$ with $m\le k$. If $\tau_s(m)\notin U$, then $\tau_s(m)\le n$ for some
$n\in N$, and $s+m'+n'\in D_{03}$, contrary to the choice of $s$. So $\tau_s(m)\in U$. As $U$ is
an upper set, $\tau_s(k)\in U$.

Suppose that the homeomorphism group is a topological group. Then $(f,h)\mapsto h^{-1}\circ f$ is
continuous. Fix $i\in I$, and put $g=\{i^-\}$ and $p=(\varnothing,3)$. The set $\mathcal O$ of
homeomorphisms sending $p$ outside ${\downarrow}\{(g,3)\}$ is open and contains the identity. So
there are neighbourhoods $\mathcal W_1$ and $\mathcal W_2$ of the identity with
$h^{-1}\circ f\in\mathcal O$ for $f\in\mathcal W_1$ and $h\in\mathcal W_2$. Let $C_1$ and $C_2$
be the countable sets given by the claim, and choose $s$ avoiding $\{g+c:c\in C_1\}\cup C_2$.
Then $g+s$ avoids $C_1$, so $\tau_{g+s}\in\mathcal W_1$ and $\tau_s\in\mathcal W_2$. But
$\tau_s^{-1}\circ\tau_{g+s}=\tau_g$ sends $p$ to $(g,3)$, a contradiction. $\blacksquare$
