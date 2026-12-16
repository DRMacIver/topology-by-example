---
name: Kannan–Rajagopalan–Hart space
cross_ids:
  pi-base: S000172
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.Kannan.Space
  module: TopologyByExample.Spaces.SetTheoretic.Bundle02
references:
  - {source: pi-base, locator: S000172}
  - {source: kannan-rajagopalan-1978-rigid-i, locator: "§2.5, pp. 121–127"}
  - {source: hart-countable-endomorphisms, locator: "Answer 434266"}
forms:
  subject: the Kannan–Rajagopalan–Hart space
---
## Definition

Take a copy $T_i$ of the tree of finite words for each integer $i$, and add two points $-\infty,+\infty$. Write $xd$ for the child obtained by adding the letter $d$ to $x$. A cone consists of a word and all its descendants. The alphabet is
$$
D=\mathbb N\times B,\qquad B=\{0,1,2\}\times A,
$$
where $A$ is countably infinite. Call the first two coordinates of a letter its row and tag.

Assign each node $x$ in each tree its own ultrafilter $u_x$ on $D$. It contains every set containing all but finitely many tag-zero letters in each sufficiently late row. Require that no map $D\to D$ carries one of these ultrafilters to another distinct node's ultrafilter.

For each nonroot node $x$ in an even tree $T_i$, assign a pair $(y,r)$ in each neighbouring tree, with $y$ a node and $r$ a row. Use the following choices of bijections throughout.

* At depth one, match the letters bijectively to pairs with $y$ of depth one in $T_{i+1}$, and separately to pairs with $y$ of depth two in $T_{i-1}$. Preserve the row of the first letter and interchange tags $0,1$ on the right and $0,2$ on the left. Use bijections from $A$ to $A\times\mathbb N$ and $A\times D\times\mathbb N$ respectively for the remaining coordinates.
* If $x$ has pair $(y,r)$, assign its child $x(n,b)$ the pair $(y(r,\beta(n))d,s)$, using fixed bijections $\beta:\mathbb N\to B$ and $b\mapsto(d,s)$ from $B$ to $D\times\mathbb N$.

A set is open precisely when it satisfies all three conditions below.

1. With any node $x$ it contains $xd$ for $u_x$-many letters $d$.
2. With a nonroot node in an even tree it contains, for each assigned pair $(y,r)$, the entire cones at $y(r,b)$ for all but finitely many $b\in B$.
3. With $+\infty$ it contains all the trees of sufficiently large index, and with $-\infty$ all those of sufficiently negative index.

## Choosing the ultrafilters

Start each filter with the stated row condition. There are continuum many independent binary tests on letters. Indeed, encode in $A$ a finite set $F\subseteq\mathbb N$, a family $H$ of finite subsets of $\mathbb N$, and an arbitrary natural number. For $R\subseteq\mathbb N$ test whether $R\cap F\in H$. For finitely many distinct $R$, choose $F$ separating them and then $H$ giving the desired answers. The spare natural number supplies infinitely many realisations in every row and tag.

Maintain that every finite pattern on unused tests occurs in every member of each filter. A filter can decide any set $E$ at a cost of finitely many tests. If adjoining $E$ breaks the condition, some pattern on a finite set of tests misses $E$ inside a filter member. Retire those tests and adjoin the complement of $E$. Any pattern on the remaining tests can be combined with the missing pattern inside that member intersected with any other filter member.

Enumerate all triples of distinct nodes $x,y$ and a function $g:D\to D$ in order type the initial ordinal of the continuum. Choose a fresh test, decide its pullback along $g$ at $x$, and impose the opposite answer at $y$. Retire the test too. At limits take unions of the increasing filters. At each stage fewer than continuum many tests have been used since each earlier stage retired only finitely many. Arbitrary ultrafilter extensions at the end preserve all the decisions.
