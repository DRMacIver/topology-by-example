---
name: A k-network for the space of words
kind: general
concerns: {properties: [sigma-locally-finite-k-network, aleph-space]}
status: lean
lean: TopologyByExample.BlockWords.Block.k_network
---
## Statement

In the [word construction](block-words.md) suppose the letters are
covered by countably many sets $L_m$ of letters, each closed and
discrete in the block $B$. Suppose also that every compact subset
of $B$ missing the two ends is finite. Then the space of words has
a [$\sigma$-locally finite $k$-network](../properties/sigma-locally-finite-k-network.md).

## Proof

Use the notation $C_n(G,w)$ and $R_n$ of the construction, allowing
arbitrary $G\subseteq B$ and using only the letters of $G$. Write
$D_n(aw)=C_n(\{a\},w)$. Group together all
$$
D_n(aw),\qquad a\in L_m,\quad w\text{ arbitrary}
$$
for each pair $m,n$. Include each $R_n$ and each $\{d_i\}$ in a
separate one-member family.

Fix $m,n$ and take $k$ large enough that $P_k,N_k$ both miss $L_m$.
Then $R_k$ misses every $D_n(aw)$ in this family. Indeed, from a
word in their intersection we could strip off the initial letters
from $P_n$ down to $aw$ while remaining in $R_k$, since $P_n$
misses $N_k$. But the first letter of any nonempty word in $R_k$
is in $P_k\cup N_k$.

At a word $bv$ use $C_k(G,v)$ for $G=B\setminus(L_m\setminus\{b\})$.
This is open since $G$ is open. If it meets $D_n(aw)$, then $aw$
is a suffix of $v$ or belongs to $C_k(G,v)$, by stripping the
common initial letters down to the base of one of the two sets.
In the latter case $aw=bv$, since $P_k$ misses $L_m$ and $b$ is
the only possible letter of $L_m$ in $G$. This gives only finitely
many possibilities. Since the $d_i$ are isolated and outside all
the $D_n(aw)$, the family is locally finite.

Let $K$ be compact inside an open set $U$. Around each point of $K$
we find a neighbourhood whose intersection with $K$ is covered by
finitely many network members lying inside $U$. At the empty word
and at the $d_i$ one member suffices.

At a word $aw$ choose $C_n(G,w)$ inside $U$ with $G$ clopen,
containing $a$ and missing both ends. Take the neighbourhood
$C_{n+1}(G,w)$. It lies in the closed set $C'_n(G,w)$ obtained from
$C_n(G,w)$ by replacing $P_n$ by $\overline{P_{n+1}}$.
On this closed set, read the letter immediately preceding the
suffix $w$. This defines a continuous map into $B$. Indeed, the
inverse image of a closed set $A$ is $C'_n(G\cap A,w)$, which
is closed by the same proof as for $C'_n(G,w)$, using only that
$G\cap A$ is closed and misses both ends.

The image of $K\cap C'_n(G,w)$ is compact and misses both ends,
so is finite. For the finitely many letters $b$ in this image
the sets $D_n(bw)$ give the required cover there. Compactness
of $K$ now gives the result by taking a finite subcover of the
chosen neighbourhoods. $\blacksquare$
