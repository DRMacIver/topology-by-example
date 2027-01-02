---
name: Automorphisms come from the ray
status: lean
lean: TopologyByExample.IntervalPoset.exists_orderIso
order: 1
---
## Statement

For every automorphism $F$ of the ordered set $X$ there is an order automorphism $e$ of $M$ such that
$F([a,b])=[e(a),e(b)]$ for all $a<b$ in $M$.

## Proof

*One-sided extensions.* Let $A=[a_1,a_2]<B=[b_1,b_2]$. If $A$ and $B$ have a common end point, then all
intervals between $A$ and $B$ have this end point, and any two of them are comparable. If they have no common
end point, then $b_1<a_1$ and $a_2<b_2$, and the intervals $[b_1,a_2]$ and $[a_1,b_2]$ lie between $A$ and $B$
and are not comparable. Call $B$ a *one-sided extension* of $A$ if $B>A$ and any two intervals between $A$ and
$B$ are comparable. So the one-sided extensions of $A$ are the intervals $[a_1,c]$ with $c>a_2$, the *right
extensions*, and the intervals $[c,a_2]$ with $c<a_1$, the *left extensions*. Two right extensions are
comparable, two left extensions are comparable, and a right extension is never comparable with a left one.

*Telling the sides apart.* The left extensions have a countable cofinal subset, formed by the
$[r_n,a_2]$ with $r_n<a_1$, where $r_n=(0,2^{-(n+1)})$. The right extensions have none, as
[countable subsets of $M$ are bounded above](../../open-long-ray/results/countable-sets-bounded.md).

The automorphism $F$ maps one-sided extensions of $A$ to one-sided extensions of $F(A)$ and preserves
comparability. So it maps the class of right extensions of $A$ onto one of the two classes of $F(A)$, and the
cofinality shows that it is the class of right extensions. The same holds for left extensions. Two
intervals with the same left end point are equal or one is a right extension of the other. Hence $F(A)$ and
$F(B)$ have the same left end point if $A$ and $B$ have, and similarly for right end points. So there are
functions $f,g:M\to M$ with
$$
F([a,b])=[f(a),g(b)]\qquad(a<b).
$$
In particular $f(a)<g(b)$ whenever $a<b$.

*The function $f$ is strictly increasing.* Let $a<a'$ and choose $b>a'$. From $[a',b]\le[a,b]$ we get
$f(a)\le f(a')$. Equality would give $F([a,b])=F([a',b])$.

*The functions are equal.* As $F$ is surjective, for all $p<q$ in $M$ there are $a<b$ with $f(a)=p$ and
$g(b)=q$. Let $c\in M$.

- If $g(c)<f(c)$, choose $a$ with $f(a)=g(c)$. Then $f(a)<f(c)$, so $a<c$ and $f(a)<g(c)$, a contradiction.
- If $f(c)<g(c)$, choose $a<b$ with $f(a)=f(c)$ and $g(b)=g(c)$. Then $a=c$, so $c<b$. For any $d<c$ the
  intervals $[d,c]$ and $[d,b]$ have the same image, a contradiction.

So $f=g$. This function is strictly increasing. It is surjective, because $M$ has no greatest element and so
every $p\in M$ is the smaller element of a pair $p<q$. So $e=f$ is an order automorphism. $\blacksquare$
