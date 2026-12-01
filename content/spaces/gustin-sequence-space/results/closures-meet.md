---
name: The closures of nonempty open sets meet
status: lean
lean: TopologyByExample.Gustin.closure_inter_closure_nonempty
order: 1
references:
  - {source: steen-seebach-2e, locator: "Example 125(2–3), p. 143"}
---
## Statement

If $A$ and $B$ are nonempty open subsets of Gustin's sequence space, then $\overline A\cap\overline B\ne\varnothing$.

## Proof

Every basic neighbourhood contains a word point. For a neighbourhood at $(n,\{s,t\})$, append one sufficiently large letter to $sq$, where $q=p(\{s,t\})^n$. This gives a word of even length in the neighbourhood.

Take word points $s\in A$ and $t\in B$. If $s=t$, this point belongs to both closures. Otherwise choose positive integers $k,l$ with $U_k(s)\subseteq A$ and $U_l(t)\subseteq B$. Choose $n$ so large that $q=p(\{s,t\})^n\geq\max(k,l)$. Then $z=(n,\{s,t\})$ belongs to both closures. Indeed, given a basic neighbourhood of $z$ of threshold $j$, choose a letter $a\geq\max(j,k,l)$. The even words $sqa$ and $tqa$ lie in that neighbourhood and belong to $A$ and $B$, respectively. $\blacksquare$
