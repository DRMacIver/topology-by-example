# Thinning simultaneous systems of names

Own `Forcing/Cichon/Thinning/`. Prove the cardinal and combinatorial
construction in Goldstern, Kellner, Mejía and Shelah, Theorem 3.1, starting
at the supply of sequences and bounds in Theorem 2.4. Work in the external
Lean universe using Mathlib cardinals. Avoid formalising an entire elementary
submodel of set theory by working with closure of names instead. The proposed
argument below needs checking.

Let X be a type coding conditions and names, with four pairs of binary
relations on X. One relation expresses that the top condition forces an
escape, the other that it forces a bound. They may be unrelated. All small
families of size below θᵢ have a common bound, and there are sequences
escaping every given y eventually at each required regular length from θᵢ
to θ∞. For i = 4 the two lengths θ₄ and θ∞ suffice. Preserve closure under
a supply of countable operations on X (forming names from antichains,
selecting reductions, evaluating codes, etc.). Ensure a prescribed set of size
at most μ₉ is present, to keep μ₉ distinct reals. The conclusion is a closed
subset of size at most μ₉ with the requisite witnesses simultaneously.

Choose large regulars as in the proof of Theorem 3.1. Process the four
relations in descending order. At the start of step i the remaining domain
is covered by a directed family of blocks. At most μ₉₋ᵢ indices occur, and
any collection of fewer than μᵢ indices has a common upper bound. Each
block still supplies bounds for its own subsets of size below θⱼ for all
j ≤ i, with the bound in that block. Initially use one block. Carry along
completed witnesses, the prescribed small set and the escape sequences for
the lengths in later steps.

1. For dᵢ form an increasing chain of length μ₉₋ᵢ of sets Uξ of size at
   most θᵢ. In GCH choose θᵢ closed under smaller powers. Close under
   the operations and under choosing bounds inside each old block for
   subsets of size below θⱼ, j ≤ i. Include all later escape sequences
   and the one at θᵢ. At each successor put in a point from the longer
   escape sequence beating every y in Uξ, possible since that sequence
   is regular and longer than θᵢ. The union is covered by blocks A ∩ Uξ.
   The new sequence escapes eventually at length μ₉₋ᵢ.
2. Inside that union do this again at length μᵢ, using smaller sets Vη
   of size θᵢ⁻ strictly below θᵢ and large enough for all future lengths.
   Close under bounds inside each A ∩ Uξ for the remaining j < i and
   include all previously completed witnesses, in particular the new escape
   sequence of length μ₉₋ᵢ. Put a bound for each A ∩ Uξ ∩ Vη into the
   next set in the chain. Escape along θᵢ at successors. In the union this
   gives a family of at most μ₉₋ᵢ many bounds covering all subsets of
   size below μᵢ. Keep this family at every later step. New blocks for
   subsequent steps are A ∩ Uξ ∩ Vη, indexed by a product of regulars.
3. Finally close under countable operations in size μ₉, retaining the
   prescribed set, escape sequences and cofinal families. In particular a
   family of bounds already covering all small sets keeps this property
   when the domain is restricted and all those bounds retained.

This brief was written by Codex (OpenAI’s AI model) working under the direction of David R. MacIver.
