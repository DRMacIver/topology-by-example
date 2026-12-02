---
name: Countable compact clopen neighbourhood bases
status: lean
lean: TopologyByExample.TodorcevicStrongS.compact_clopen_basis
order: 3
references:
- source: todorcevic-1989-partition
  locator: Chapter 2, pp. 23–26
---
## Statement

For each $\beta$, the sets $B(\beta,n)$ form a neighbourhood basis. Every $B(\beta,n)$ is countable, compact and clopen.

## Proof

*The meeting sets and their cells.* Outside any cylinder of depth $n$ around $f_\beta$, a point $\alpha\in H_\beta$ has $\Delta(f_\alpha,f_\beta)<n$. Its code $q_\beta(\alpha)$ is consequently at most $\max_{k<n}f_\beta(k)$. Injectivity of $q_\beta$ makes this exceptional set finite. Thus the distinct points $f_\alpha$, for $\alpha\in H_\beta$, converge cofinitely to $f_\beta$.

For $\alpha\in H_\beta$, let $P_{\beta,\alpha}$ be the shortest cylinder around $f_\alpha$ disjoint from the other meeting points and $f_\beta$. Such a cylinder exists because those other points, together with their limit, form a compact set. Distinct cells are disjoint. A point lies in $P_{\beta,\alpha}$ exactly when $f_\alpha$ is uniquely closest to it: agreement up to the cell's depth beats every other code, and any shorter prefix still meets another code. Hence the defining recursion can be written
$$C_\beta=\{\beta\}\cup\bigcup_{\alpha\in H_\beta}
\bigl(C_\alpha\cap f^{-1}(P_{\beta,\alpha})\bigr).$$
Here $f(\gamma)=f_\gamma$.

*The basis condition.* The recursion gives $C_\beta\subseteq\beta+1$. If $\gamma\in B(\beta,n)$ and $\gamma\ne\beta$, it belongs to one earlier piece $C_\alpha\cap f^{-1}(P_{\beta,\alpha})$. By induction, a sufficiently small basic neighbourhood of $\gamma$ lies in $C_\alpha$. Increasing its prefix depth keeps it inside the cell and the depth-$n$ cylinder around $f_\beta$. This gives a basic neighbourhood of $\gamma$ contained in $B(\beta,n)$. At $\gamma=\beta$ the set itself suffices. Intersecting two basic neighbourhoods at a point is handled by taking the larger depth of their refinements there. The sets therefore form a basis, and the displayed countable family is a local basis at each point. Their bounded ordinal supports make them countable. The map $f$ is continuous because arbitrary finite prefixes can be required in a basic neighbourhood; it is injective by strict eventual increase of the scale, so the topology is Hausdorff.

*Compactness.* Induct on $\beta$. Given an open cover of $C_\beta$, a member containing $\beta$ contains some $B(\beta,n)$. All but finitely many meeting centres lie in the depth-$n$ cylinder around $f_\beta$. If a centre lies there, its entire cell lies there: the cell is a cylinder avoiding $f_\beta$, and two intersecting cylinders are nested. Thus only finitely many earlier pieces remain to be covered. Each is a closed subset of an earlier compact $C_\alpha$, so each has a finite subcover. This proves compactness of $C_\beta$. Each $B(\beta,n)$ is its intersection with the inverse image of a closed cylinder, and is compact too. Since these sets are open and the space is Hausdorff, they are clopen. $\blacksquare$
