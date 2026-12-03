---
name: Adjoining closed intervals and their interiors
status: lean
lean: TopologyByExample.BookIllustrations.adjoining_closed_intervals
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 6, p. 61'}
---
## Statement

A subset of a topological space is *regular closed* if it equals the closure of its interior. In $\mathbb{R}$, the closed intervals $L = [0, 1/2]$ and $R = [1/2, 1]$ are both regular closed, whereas their intersection $L \cap R = \{1/2\}$ is not regular closed. Moreover,
$$\operatorname{int}(L) \cup \operatorname{int}(R) = (0, 1/2) \cup (1/2, 1), \qquad
\operatorname{int}(L \cup R) = (0, 1).$$

## Proof

The interiors of $L$ and $R$ in $\mathbb{R}$ are $(0, 1/2)$ and $(1/2, 1)$, whose closures are $[0, 1/2] = L$ and $[1/2, 1] = R$, so both intervals are regular closed. Their intersection $\{1/2\}$ has empty interior in $\mathbb{R}$, so the closure of its interior is $\emptyset \ne \{1/2\}$. Finally, $L \cup R = [0, 1]$ has interior $(0, 1)$, which contains the midpoint $1/2$ omitted from $\operatorname{int}(L) \cup \operatorname{int}(R) = (0, 1/2) \cup (1/2, 1)$. $\blacksquare$
