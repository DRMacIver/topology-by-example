---
value: true
status: lean
lean: TopologyByExample.SumLuzinSpace.omegaMenger
lean_proof: TopologyByExample.SumLuzinSpace.omegaMenger required_pos_ch
---
We use the notation of the [definition](index.md).

*Finite good subfamilies.* Let $\mathcal U$ be a family of open subsets of $\mathbb R$ such that every finite subset of $L$ lies in a
member of $\mathcal U$. We claim that for each finite $A\subseteq L$ and each list there are a finite $\mathcal F\subseteq\mathcal U$ and an open
$W\supseteq A$ such that $\mathcal F$ is good for $W$ and the list. For the empty list take one member of $\mathcal U$ containing $A$ as $W$, and let
$\mathcal F=\{W\}$.

Consider a list $(r,l)$ and let $c\in[0,5]$. Some $\alpha$ has $(c_\alpha,s_\alpha)=(c,r)$, so $a=x_\alpha$ satisfies $a\in L\cap r$ and
$c-a\in L$. By induction there are a finite $\mathcal F_c\subseteq\mathcal U$ and an open $W_c\supseteq A\cup\{a,c-a\}$ such that $\mathcal F_c$ is good for
$W_c$ and $l$. Choose an open $t_c\ni a$ and a neighbourhood $O_c$ of $c$ such that $t_c\subseteq r\cap W_c$ and $c'-t_c\subseteq W_c$
for all $c'\in O_c$. Then $\mathcal F_c$ is good for $W_c\cup t_c\cup(c'-t_c)=W_c$ and $l$ for all $c'\in O_c$. By compactness finitely many sets $O_c$
cover $[0,5]$. The union of the corresponding $\mathcal F_c$ and the intersection of the corresponding $W_c$ are as required.

*Good families stay good.* If $\mathcal G_\beta$ is good on $L_\beta$, then it is good on $L_\alpha$ for all $\alpha\ge\beta$, by induction on
$\alpha$. Indeed, a finite subset of $L_\alpha$ is contained in $L_\beta$ or in $L_\delta\cup\{x_\delta,c_\delta-x_\delta\}$ for some $\delta$ with
$\beta\le\delta<\alpha$, and the choice of $x_\delta$ applies. Hence $\mathcal G_\beta$ is good on $L$. With the empty list, every finite subset of
$L$ lies in a member of $\mathcal G_\beta$.

*Selection.* Let $\mathcal U_0,\mathcal U_1,\dots$ be $\omega$-covers of $L$. By [second countability](../../theorems/second-countable-implies-omega-lindelof.md) each $\mathcal U_n$ has a countable
$\omega$-subcover, listed as $(V_{n,j}\cap L)_{j\in\mathbb N}$ with $V_{n,j}$ open in $\mathbb R$. Let $\mathcal V_\beta$ be the sequence $(V_{n,j})$. There are only
countably many pairs of a finite subset of $L_\beta$ and a list. Assign the $n$th pair to the family $\{V_{n,j}:j\in\mathbb N\}$, and let
$k_n$ be such that the sets $V_{n,j}$ with $j\le k_n$ are good for this pair. All these sets together form a family that is good on $L_\beta$. So
$\mathcal G_\beta$ is good on $L_\beta$, and therefore on $L$. It consists of finitely many $V_{n,j}$ for each $n$, and their traces on
$L$ are the required finite selections. $\blacksquare$
