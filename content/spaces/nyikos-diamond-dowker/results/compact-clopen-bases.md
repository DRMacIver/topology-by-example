---
name: Compact clopen neighbourhoods and coherent stages
status: lean
lean: TopologyByExample.NyikosDowker.compact_clopen_bases_and_stages
references:
- {source: nyikos-1999-dowker, locator: "Section 1.2, pp. 266–269"}
---
## Statement

For every $x \in X$, the sets $V_r(x)$ ($r \in \mathbb{N}$) constructed in the
definition are compact and clopen and form a neighbourhood basis at $x$ in $X$.
Moreover, every stage $X_\lambda$ is an open subspace of $X$.

## Proof

We argue by transfinite induction on countable limit ordinals $\lambda$ that
$X_\lambda$ is Hausdorff, every point $x \in X_\lambda$ has $\{V_r(x) : r \in \mathbb{N}\}$
as a compact clopen neighbourhood basis in $X_\lambda$, and every earlier stage
$X_\mu$ ($\mu < \lambda$) is an open subspace of $X_\lambda$.

*Initial stage ($\lambda = \omega$).* The discrete space $X_\omega$ is Hausdorff,
and the singletons $V_r(p, q) = \{(p, q)\}$ are compact and clopen.

*Successor stage ($\lambda$ to $\lambda + \omega$).* The centres
$(\xi_\lambda(p, q, n), i)$ ($p, q, n \in \mathbb{N}$, $i \le q$) are pairwise
distinct because $e : \mathbb{N}^3 \to \mathbb{N}$ is a bijection and $L_\lambda$
is strictly increasing. They form a closed discrete subset of $X_\lambda$: every
point $y = (\alpha, j) \in X_\lambda$ has a basic open neighbourhood $V_0(y)$
contained in $(\alpha + 1) \times \mathbb{N}$ (singletons in $X_\omega$, and at
each earlier successor stage $\mu$ to $\mu + \omega$ the sets attached to
$(\mu + p', q')$ lie in $X_\mu = \mu \times \mathbb{N}$). Because $L_\lambda$ is
strictly increasing with supremum $\lambda > \alpha$ and $e$ is injective, only
finitely many triples $(p, q, n)$ satisfy $\xi_\lambda(p, q, n) \le \alpha$, and
each contributes at most $q + 1$ centres; removing the finitely many centres
other than $y$ from $V_0(y)$ leaves an open neighbourhood of $y$ in the Hausdorff
space $X_\lambda$ meeting the set of centres in at most $\{y\}$.
Because $X_\lambda$ is countable, locally compact, and Hausdorff, it is
$\sigma$-compact and regular, hence paracompact. A closed discrete subset of a
paracompact Hausdorff space admits a discrete family of pairwise disjoint open
neighbourhoods; shrinking each neighbourhood to a basic compact clopen
neighbourhood in $X_\lambda$ that satisfies the height, block, and finitely many
avoidance conditions ($m \le p + q + n$) yields the required family
$\{K_{p,q,n,i}\}$.

For fixed $(p, q) \in \mathbb{N}^2$, set $C_{p,q,n} = \bigcup_{i \le q} K_{p,q,n,i}$.
Each $C_{p,q,n}$ is a finite union of compact clopen sets, hence compact and
clopen in $X_\lambda$, and the family $\{C_{p,q,n} : n \in \mathbb{N}\}$ is
discrete and pairwise disjoint in $X_\lambda$. Adjoining $(\lambda + p, q)$ with
the neighbourhood basis $V_r(\lambda + p, q) = \{(\lambda + p, q)\} \cup \bigcup_{n \ge r} C_{p,q,n}$
makes $V_r(\lambda + p, q)$ the one-point compactification of the disjoint union
$\bigcup_{n \ge r} C_{p,q,n}$: any open cover of $V_r(\lambda + p, q)$ has a
member containing $V_s(\lambda + p, q)$ for some $s \ge r$, leaving only the
finitely many compact sets $C_{p,q,n}$ ($r \le n < s$) to cover. Hence each
$V_r(\lambda + p, q)$ is compact and open.

As shown in the proof that $X$ is [Hausdorff](../t2.md), $X_{\lambda + \omega}$
is Hausdorff, so each compact set $V_r(\lambda + p, q)$ is also closed. Moreover, $X_\lambda$ is open in
$X_{\lambda + \omega}$ with its original topology, so every earlier stage
$X_\mu$ ($\mu \le \lambda$) remains an open subspace and every point of
$X_\lambda$ retains its compact clopen neighbourhood basis.

*Limit stage and final space $X$.* At a limit of smaller nonzero countable limit
ordinals, a subset of $X_\lambda$ is open if and only if its trace on each
earlier $X_\mu$ is open, and the open sets of $X$ are the unions of open sets of
the stages $X_\lambda$. Because each earlier stage is open in every later stage,
every $X_\lambda$ is an open subspace of $X$. Therefore each $V_r(x)$ remains
open and compact in $X$, remains a neighbourhood basis at $x$ in $X$, and is
closed because $X$ is [Hausdorff](../t2.md). $\blacksquare$
