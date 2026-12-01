---
name: Interior and a countable intersection of intervals
status: lean
lean: TopologyByExample.BookIllustrations.shrinking_intervals
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 4, p. 60'}
---
## Statement

For $n\in\mathbb N$ put $U_n=(1-1/(n+1),1+1/(n+1))$. Each $U_n$ is
homeomorphic to $\mathbb R$, and
$$\bigcap_n U_n=\{1\},\qquad
\operatorname{int}\!\left(\bigcap_n U_n\right)=\varnothing,\qquad
\bigcap_n\operatorname{int}(U_n)=\{1\}.$$

## Proof

Every nonempty bounded open real interval is homeomorphic to $\mathbb R$.
The point one belongs to every $U_n$. If $x\ne1$, choose $n$ with
$1/(n+1)<|x-1|$; then $x\notin U_n$. The intersection is therefore the
singleton $\{1\}$, whose interior is empty. Each $U_n$ is open, so taking
the interiors first leaves the intersection unchanged. $\blacksquare$
