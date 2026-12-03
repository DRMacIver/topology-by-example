---
name: Extension from the zero-set compactification
kind: general
status: lean
lean: TopologyByExample.ZeroSets.ZUltrafilter.existsUnique_extension_described
references:
  - {source: steen-seebach-2e, locator: 'Example 110, item 6, p. 132; continuity argument corrected'}
concerns:
  properties: [compact, t2, completely-regular]
---
## Statement

Let $X$ be a topological space, let $Y$ be a compact Hausdorff space, and let $f : X \to Y$ be continuous. In the [space of zero-set ultrafilters](stone-cech-zero-set-compactification.md) $\mathcal{Z}^*(X)$, write $j(x)$ for the ultrafilter of zero-sets containing $x$, and $C_B = \{\mathcal{F} \in \mathcal{Z}^*(X) : B \in \mathcal{F}\}$ for each zero-set $B \subseteq X$.
Then there is a unique continuous map $\bar{f} : \mathcal{Z}^*(X) \to Y$ satisfying $\bar{f} \circ j = f$.
Moreover, its value at each $\mathcal{F} \in \mathcal{Z}^*(X)$ is characterised by
$$\{\bar{f}(\mathcal{F})\} = \bigcap \{A \subseteq Y : A \text{ is a zero-set and } f^{-1}(A) \in \mathcal{F}\},$$
and for every closed set $K \subseteq Y$,
$$\bar{f}^{-1}(K) = \bigcap \{C_{f^{-1}(A)} : A \text{ is a zero-set in } Y \text{ and } K \subseteq \operatorname{int}_Y A\}.$$

## Proof

Because $Y$ is compact and Hausdorff, it is [normal](compact-t2-implies-normal.md) and hence [completely regular](normal-r0-implies-completely-regular.md).

For each $\mathcal{F} \in \mathcal{Z}^*(X)$, choose an ordinary ultrafilter $\mathscr{U}$ on $X$ whose zero-set trace is $\mathcal{F}$ (as shown in the [zero-set construction](stone-cech-zero-set-compactification.md)). Since $Y$ is compact Hausdorff, the image ultrafilter $f_* \mathscr{U}$ converges to a unique point $p \in Y$; set $\bar{f}(\mathcal{F}) = p$. For every $B \in \mathcal{F}$ we have $B \in \mathscr{U}$, so $f(B) \in f_* \mathscr{U}$ and hence $p \in \overline{f(B)}$. In particular, if $A \subseteq Y$ is a zero-set with $f^{-1}(A) \in \mathcal{F}$, then $A$ is closed and $p \in \overline{f(f^{-1}(A))} \subseteq A$.

Conversely, if $A \subseteq Y$ is a zero-set with $p \in \operatorname{int}_Y A$, then $f^{-1}(A) \in \mathcal{F}$. Otherwise, by maximality of $\mathcal{F}$, there is a zero-set $B \in \mathcal{F}$ disjoint from $f^{-1}(A)$. Then $f(B) \subseteq Y \setminus A$, so $\overline{f(B)} \subseteq Y \setminus \operatorname{int}_Y A$, contradicting $p \in \overline{f(B)}$.

*Pointwise characterisation and extension.* The two properties above show that the intersection $\bigcap \{A \subseteq Y : A \text{ is a zero-set and } f^{-1}(A) \in \mathcal{F}\}$ equals $\{p\}$. Indeed, $p$ lies in every term; if $q \in Y$ is distinct from $p$, complete regularity gives a continuous map $g : Y \to I$ with $g(p) = 0$ and $g(q) = 1$, and the zero-set $A = \{y \in Y : g(y) \le 1/2\} = (\max(g - 1/2, 0))^{-1}(\{0\})$ contains the open neighbourhood $\{y : g(y) < 1/2\}$ of $p$ while omitting $q$, so $f^{-1}(A) \in \mathcal{F}$ and $q$ is excluded from the intersection. When $\mathcal{F} = j(x)$, every zero-set $A \subseteq Y$ containing $f(x)$ has $x \in f^{-1}(A)$, so $f^{-1}(A) \in j(x)$; since the intersection is $\{p\}$, we obtain $\bar{f}(j(x)) = f(x)$.

*Closed inverse-image formula, continuity and uniqueness.* Let $K \subseteq Y$ be closed. If $\bar{f}(\mathcal{F}) \in K$ and $A \subseteq Y$ is a zero-set with $K \subseteq \operatorname{int}_Y A$, then $\bar{f}(\mathcal{F}) \in \operatorname{int}_Y A$, so $f^{-1}(A) \in \mathcal{F}$ and hence $\mathcal{F} \in C_{f^{-1}(A)}$. Conversely, if $\bar{f}(\mathcal{F}) \notin K$, complete regularity gives a continuous $g : Y \to I$ with $g(\bar{f}(\mathcal{F})) = 0$ and $g = 1$ on $K$. The zero-set $A = \{y \in Y : g(y) \ge 1/2\}$ contains the open set $\{y : g(y) > 1/2\} \supseteq K$ in its interior and omits $\bar{f}(\mathcal{F})$, so $f^{-1}(A) \notin \mathcal{F}$ and $\mathcal{F} \notin C_{f^{-1}(A)}$. Thus the displayed formula for $\bar{f}^{-1}(K)$ holds.

Because each $C_{f^{-1}(A)}$ is closed in $\mathcal{Z}^*(X)$, this formula shows that $\bar{f}^{-1}(K)$ is closed for every closed $K \subseteq Y$, so $\bar{f}$ is continuous. Finally, $j(X)$ is dense in $\mathcal{Z}^*(X)$ and $Y$ is Hausdorff, so $\bar{f}$ is the unique continuous map satisfying $\bar{f} \circ j = f$. $\blacksquare$
