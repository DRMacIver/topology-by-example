/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch12

/-!
# Halbeisen 12.4: Carlson's Lemma

The item asserts that, for a fixed Ramsey partition-family `C`, every colouring of the finite partitions with
`n` blocks by `r` colours is monochromatic on the star-neighbourhood `(S₀, Xbar)^(n)*` of some infinite partition
`Xbar` in `C` lying in a given dual Ellentuck neighbourhood `(S₀, X₀)^ω` with `|S₀| = n`. The statement uses the
glossary notions `IsRamseyPartitionFamily`, `dualEllentuckNbhd`, `dualEllentuckStarNbhd` and `IsCDense`, and the
colouring is a total function on finite partitions whose values on `(ω)^(n)` are the only ones that matter. The
standing pair `(S₀, X₀)` of the notation is an explicit hypothesis, `IsDualEllentuckPair S₀ X₀`.

The item's statement reads "and `X ∈ 𝒞`" after the dual Ellentuck neighbourhood, with `X` appearing nowhere else.
The clause is read as `X₀ ∈ 𝒞`, the membership of the neighbourhood's own partition `X₀` in the family, and is
stated as the hypothesis `hX₀`; the conclusion forces it anyway, since `𝒞` is closed under refinement. Three
claims of the proof are stated as separate theorems, in the setting of the proof: the remark that some colour
class is dense in a neighbourhood, Claim 1, and the extension step left to the reader as Claim 4*. In Claim 4* the
book's density levels are corrected to the levels of the sets they concern (see its docstring).

The proof follows the book's plan: Claim 1 and the Hales–Jewett step of Claim 2 (through Mathlib's
`Combinatorics.Line.exists_mono_in_high_dimension`), then Claims 3 and 4, each Maiden strategy being turned into
a common refinement in `𝒞` of the moves of one run by the Ramsey property (`game_lemma`). Two points of the
book's argument are handled differently. In the game of `𝒞` each new finite partition must extend the star of
the previous one, while the partitions produced by Claim 3 may start their new block anywhere; the Maiden
therefore plays such a partition cut just before its new block, and the density obtained in Claim 3 carries
over to the neighbourhood of that cut (`split_var`, `dense_split`). Claim 4 is proved in the form needed by the
final game, with the stars made explicit (`claim4`). Claim 4* (`exists_extension_step`) is then derived from
the lemma itself, applied to `U^*` once for each `n`-block coarsening of `U^*`; its density hypothesis is not
needed for this.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-! ### Partitions as equivalence relations

The proof works with the equivalence relation `PR P` of a family of blocks `P` ("`x` and `y` lie in a common
block"). The relations `⊑` and `≼` of the glossary are characterised through it, and new partitions are built
from relations with `ofRel`. -/

/-- Two numbers lie in a common block of the family `P`. -/
private def PR (P : Set (Set ℕ)) (x y : ℕ) : Prop := ∃ p ∈ P, x ∈ p ∧ y ∈ p

private lemma block_unique {P : Set (Set ℕ)} (hP : IsPartition P) {p q : Set ℕ} (hp : p ∈ P)
    (hq : q ∈ P) {x : ℕ} (hxp : x ∈ p) (hxq : x ∈ q) : p = q := by
  by_contra hne
  exact Set.disjoint_left.mp (hP.2 p hp q hq hne) hxp hxq

private lemma PR.symm {P : Set (Set ℕ)} {x y : ℕ} (h : PR P x y) : PR P y x := by
  obtain ⟨p, hp, hx, hy⟩ := h
  exact ⟨p, hp, hy, hx⟩

private lemma PR.trans {P : Set (Set ℕ)} (hP : IsPartition P) {x y z : ℕ} (h1 : PR P x y)
    (h2 : PR P y z) : PR P x z := by
  obtain ⟨p, hp, hx, hy⟩ := h1
  obtain ⟨q, hq, hy', hz⟩ := h2
  obtain rfl := block_unique hP hp hq hy hy'
  exact ⟨p, hp, hx, hz⟩

private lemma PR.left {P : Set (Set ℕ)} {x y : ℕ} (h : PR P x y) : x ∈ partitionDom P := by
  obtain ⟨p, hp, hx, -⟩ := h
  exact Set.mem_sUnion_of_mem hx hp

private lemma PR.right {P : Set (Set ℕ)} {x y : ℕ} (h : PR P x y) : y ∈ partitionDom P := by
  obtain ⟨p, hp, -, hy⟩ := h
  exact Set.mem_sUnion_of_mem hy hp

private lemma PR.refl {P : Set (Set ℕ)} {x : ℕ} (h : x ∈ partitionDom P) : PR P x x := by
  obtain ⟨p, hp, hx⟩ := Set.mem_sUnion.mp h
  exact ⟨p, hp, hx, hx⟩

private lemma block_nonempty {P : Set (Set ℕ)} (hP : IsPartition P) {p : Set ℕ} (hp : p ∈ P) :
    p.Nonempty :=
  Set.ne_empty_iff_nonempty.mp (by rintro rfl; exact hP.1 hp)

private lemma block_eq {P : Set (Set ℕ)} (hP : IsPartition P) {p : Set ℕ} (hp : p ∈ P) {a : ℕ}
    (ha : a ∈ p) : p = {y | PR P a y} := by
  ext y
  constructor
  · intro hy
    exact ⟨p, hp, ha, hy⟩
  · rintro ⟨q, hq, haq, hyq⟩
    rw [block_unique hP hp hq ha haq]
    exact hyq

/-- `⊑` through the relations: `P ⊑ Q` says that numbers of `Dom(P)` in a common block of `Q` lie in a
common block of `P`. -/
private lemma coarser_iff {P Q : Set (Set ℕ)} (hP : IsPartition P) (hQ : IsPartition Q) :
    IsCoarserThan P Q ↔
      ∀ x y, x ∈ partitionDom P → y ∈ partitionDom P → PR Q x y → PR P x y := by
  constructor
  · intro h x y hx hy hxy
    obtain ⟨p, hp, hxp⟩ := Set.mem_sUnion.mp hx
    obtain ⟨R, hRQ, hpR⟩ := h p hp
    obtain ⟨q, hq, hxq, hyq⟩ := hxy
    have hxin : x ∈ p ∩ partitionDom Q := ⟨hxp, Set.mem_sUnion_of_mem hxq hq⟩
    rw [hpR] at hxin
    obtain ⟨_, ⟨q', hq'R, rfl⟩, hxq', -⟩ := hxin
    obtain rfl := block_unique hQ (hRQ hq'R) hq hxq' hxq
    have hyin : y ∈ p ∩ partitionDom Q := by
      rw [hpR]
      exact ⟨q' ∩ partitionDom P, ⟨q', hq'R, rfl⟩, hyq, hy⟩
    exact ⟨p, hp, hxp, hyin.1⟩
  · intro h p hp
    refine ⟨{q | q ∈ Q ∧ (q ∩ p).Nonempty}, fun q hq => hq.1, ?_⟩
    ext z
    constructor
    · rintro ⟨hzp, hzQ⟩
      obtain ⟨q, hq, hzq⟩ := Set.mem_sUnion.mp hzQ
      exact ⟨q ∩ partitionDom P, ⟨q, ⟨hq, z, hzq, hzp⟩, rfl⟩, hzq, Set.mem_sUnion_of_mem hzp hp⟩
    · rintro ⟨_, ⟨q, ⟨hq, w, hwq, hwp⟩, rfl⟩, hzq, hzP⟩
      obtain ⟨p', hp', hwp', hzp'⟩ :=
        h w z (Set.mem_sUnion_of_mem hwp hp) hzP ⟨q, hq, hwq, hzq⟩
      obtain rfl := block_unique hP hp' hp hwp' hwp
      exact ⟨hzp', Set.mem_sUnion_of_mem hzq hq⟩

/-- `≼` through the relations: `P ≼ Q` says that `Dom(P) ⊆ Dom(Q)` and that `P` and `Q` relate the same
numbers of `Dom(P)`. -/
private lemma prec_iff {P Q : Set (Set ℕ)} (hP : IsPartition P) (hQ : IsPartition Q) :
    PrecEqPartition P Q ↔ partitionDom P ⊆ partitionDom Q ∧
      ∀ x y, x ∈ partitionDom P → y ∈ partitionDom P → (PR P x y ↔ PR Q x y) := by
  constructor
  · intro h
    have hdom : partitionDom P ⊆ partitionDom Q := by
      intro x hx
      obtain ⟨p, hp, hxp⟩ := Set.mem_sUnion.mp hx
      obtain ⟨q, hq, hqp⟩ := h p hp
      have : x ∈ q ∩ partitionDom P := by rw [hqp]; exact hxp
      exact Set.mem_sUnion_of_mem this.1 hq
    refine ⟨hdom, fun x y hx hy => ⟨fun hxy => ?_, fun hxy => ?_⟩⟩
    · obtain ⟨p, hp, hxp, hyp⟩ := hxy
      obtain ⟨q, hq, hqp⟩ := h p hp
      rw [← hqp] at hxp hyp
      exact ⟨q, hq, hxp.1, hyp.1⟩
    · obtain ⟨q, hq, hxq, hyq⟩ := hxy
      obtain ⟨p, hp, hxp⟩ := Set.mem_sUnion.mp hx
      obtain ⟨q', hq', hqp⟩ := h p hp
      have hx' : x ∈ q' := by rw [← hqp] at hxp; exact hxp.1
      obtain rfl := block_unique hQ hq' hq hx' hxq
      have : y ∈ p := by rw [← hqp]; exact ⟨hyq, hy⟩
      exact ⟨p, hp, hxp, this⟩
  · rintro ⟨hdom, h⟩ p hp
    have hne : p.Nonempty := block_nonempty hP hp
    obtain ⟨a, hap⟩ := hne
    have haP : a ∈ partitionDom P := Set.mem_sUnion_of_mem hap hp
    obtain ⟨q, hq, haq⟩ := Set.mem_sUnion.mp (hdom haP)
    refine ⟨q, hq, ?_⟩
    ext z
    constructor
    · rintro ⟨hzq, hzP⟩
      obtain ⟨p', hp', hap', hzp'⟩ := (h a z haP hzP).mpr ⟨q, hq, haq, hzq⟩
      obtain rfl := block_unique hP hp' hp hap' hap
      exact hzp'
    · intro hzp
      have hzP := Set.mem_sUnion_of_mem hzp hp
      obtain ⟨q', hq', haq', hzq'⟩ := (h a z haP hzP).mp ⟨p, hp, hap, hzp⟩
      obtain rfl := block_unique hQ hq' hq haq' haq
      exact ⟨hzq', hzP⟩

/-- A relation that is an equivalence relation on `D`. -/
private structure EqvOn (D : Set ℕ) (r : ℕ → ℕ → Prop) : Prop where
  refl : ∀ x ∈ D, r x x
  symm : ∀ x y, x ∈ D → y ∈ D → r x y → r y x
  trans : ∀ x y z, x ∈ D → y ∈ D → z ∈ D → r x y → r y z → r x z

/-- The partition of `D` into the classes of the relation `r`. -/
private def ofRel (D : Set ℕ) (r : ℕ → ℕ → Prop) : Set (Set ℕ) :=
  {c | ∃ x ∈ D, c = {y | y ∈ D ∧ r x y}}

private lemma PR_ofRel {D : Set ℕ} {r : ℕ → ℕ → Prop} (h : EqvOn D r) {x y : ℕ} :
    PR (ofRel D r) x y ↔ x ∈ D ∧ y ∈ D ∧ r x y := by
  constructor
  · rintro ⟨c, ⟨a, haD, rfl⟩, ⟨hxD, hax⟩, ⟨hyD, hay⟩⟩
    exact ⟨hxD, hyD, h.trans x a y hxD haD hyD (h.symm a x haD hxD hax) hay⟩
  · rintro ⟨hx, hy, hxy⟩
    exact ⟨_, ⟨x, hx, rfl⟩, ⟨hx, h.refl x hx⟩, ⟨hy, hxy⟩⟩

private lemma isPartition_ofRel {D : Set ℕ} {r : ℕ → ℕ → Prop} (h : EqvOn D r) :
    IsPartition (ofRel D r) := by
  refine ⟨?_, ?_⟩
  · rintro ⟨a, haD, he⟩
    have : a ∈ ({y | y ∈ D ∧ r a y} : Set ℕ) := ⟨haD, h.refl a haD⟩
    rw [← he] at this
    exact this
  · rintro p ⟨a, haD, rfl⟩ q ⟨b, hbD, rfl⟩ hne
    rw [Set.disjoint_left]
    rintro z ⟨hzD, haz⟩ ⟨-, hbz⟩
    apply hne
    ext w
    constructor
    · rintro ⟨hwD, haw⟩
      exact ⟨hwD, h.trans b z w hbD hzD hwD hbz
        (h.trans z a w hzD haD hwD (h.symm a z haD hzD haz) haw)⟩
    · rintro ⟨hwD, hbw⟩
      exact ⟨hwD, h.trans a z w haD hzD hwD haz
        (h.trans z b w hzD hbD hwD (h.symm b z hbD hzD hbz) hbw)⟩

private lemma dom_ofRel {D : Set ℕ} {r : ℕ → ℕ → Prop} (h : EqvOn D r) :
    partitionDom (ofRel D r) = D := by
  ext x
  constructor
  · intro hx
    exact (PR_ofRel h).mp (PR.refl hx) |>.1
  · intro hx
    exact PR.left ((PR_ofRel h).mpr ⟨hx, hx, h.refl x hx⟩)

private lemma subset_of_PR {P Q : Set (Set ℕ)} (hP : IsPartition P) (hQ : IsPartition Q)
    (h : ∀ x y, PR P x y → PR Q x y) (h' : ∀ x y, PR Q x y → PR P x y) : P ⊆ Q := by
  intro p hp
  have hne : p.Nonempty := block_nonempty hP hp
  obtain ⟨a, hap⟩ := hne
  obtain ⟨q, hq, haq, -⟩ := h a a ⟨p, hp, hap, hap⟩
  have : p = q := by
    rw [block_eq hP hp hap, block_eq hQ hq haq]
    ext y
    exact ⟨h a y, h' a y⟩
  rw [this]
  exact hq

/-- Two partitions with the same relation are equal. -/
private lemma eq_of_PR {P Q : Set (Set ℕ)} (hP : IsPartition P) (hQ : IsPartition Q)
    (h : ∀ x y, PR P x y ↔ PR Q x y) : P = Q :=
  Set.Subset.antisymm (subset_of_PR hP hQ (fun x y => (h x y).mp) (fun x y => (h x y).mpr))
    (subset_of_PR hQ hP (fun x y => (h x y).mpr) (fun x y => (h x y).mp))

/-! ### Finite partitions, the star, and counting blocks -/

/-- The number `n` with `Dom(S) = n`, for `S ∈ ((ω))`. -/
private noncomputable abbrev fd (S : Set (Set ℕ)) : ℕ := (partitionDom S).ncard

private lemma dom_fin {S : Set (Set ℕ)} (hS : S ∈ omegaFinPartitions) :
    partitionDom S = Iio (fd S) := by
  obtain ⟨-, n, hn⟩ := hS
  rw [hn]
  simp [fd, hn]

private lemma fin_of {S : Set (Set ℕ)} (hS : IsPartition S) {d : ℕ} (hd : partitionDom S = Iio d) :
    S ∈ omegaFinPartitions ∧ fd S = d :=
  ⟨⟨hS, d, hd⟩, by simp [fd, hd]⟩

private lemma finite_of_fin {S : Set (Set ℕ)} (hS : S ∈ omegaFinPartitions) : S.Finite := by
  apply ((Set.finite_Iio (fd S)).finite_subsets).subset
  intro p hp
  rw [← dom_fin hS]
  exact Set.subset_sUnion_of_mem hp

private lemma star_eq (S : Set (Set ℕ)) : partitionStar S = insert {fd S} S := rfl

private lemma not_mem_dom_fd {S : Set (Set ℕ)} (hS : S ∈ omegaFinPartitions) :
    fd S ∉ partitionDom S := by
  rw [dom_fin hS]
  simp

private lemma star_isPartition {S : Set (Set ℕ)} (hS : S ∈ omegaFinPartitions) :
    IsPartition (partitionStar S) := by
  refine ⟨?_, ?_⟩
  · rw [star_eq]
    rintro (h | h)
    · exact (Set.singleton_nonempty _).ne_empty h.symm
    · exact hS.1.1 h
  · rw [star_eq]
    have hsep : ∀ p ∈ S, Disjoint ({fd S} : Set ℕ) p := by
      intro p hp
      rw [Set.disjoint_singleton_left]
      intro h
      exact not_mem_dom_fd hS (Set.mem_sUnion_of_mem h hp)
    rintro p (rfl | hp) q (rfl | hq) hne
    · exact absurd rfl hne
    · exact hsep q hq
    · exact (hsep p hp).symm
    · exact hS.1.2 p hp q hq hne

private lemma star_dom {S : Set (Set ℕ)} (hS : S ∈ omegaFinPartitions) :
    partitionDom (partitionStar S) = Iio (fd S + 1) := by
  rw [star_eq, partitionDom, Set.sUnion_insert]
  change {fd S} ∪ partitionDom S = _
  rw [dom_fin hS]
  ext x
  simp only [Set.mem_union, Set.mem_singleton_iff, Set.mem_Iio]
  omega

private lemma star_fin {S : Set (Set ℕ)} (hS : S ∈ omegaFinPartitions) :
    partitionStar S ∈ omegaFinPartitions ∧ fd (partitionStar S) = fd S + 1 :=
  fin_of (star_isPartition hS) (star_dom hS)

private lemma star_PR {S : Set (Set ℕ)} {x y : ℕ} :
    PR (partitionStar S) x y ↔ PR S x y ∨ (x = fd S ∧ y = fd S) := by
  rw [PR, star_eq]
  constructor
  · rintro ⟨p, rfl | hp, hx, hy⟩
    · exact Or.inr ⟨hx, hy⟩
    · exact Or.inl ⟨p, hp, hx, hy⟩
  · rintro (⟨p, hp, hx, hy⟩ | ⟨rfl, rfl⟩)
    · exact ⟨p, Set.mem_insert_of_mem _ hp, hx, hy⟩
    · exact ⟨{fd S}, Set.mem_insert _ _, rfl, rfl⟩

/-- Every block of `Q` meets `D`: each number of `Dom(Q)` is related in `Q` to some number of `D`. -/
private def AllMeet (Q : Set (Set ℕ)) (D : Set ℕ) : Prop :=
  ∀ x ∈ partitionDom Q, ∃ a ∈ D, PR Q x a

private lemma encard_prec {P Q : Set (Set ℕ)} (hP : IsPartition P) (hQ : IsPartition Q)
    (h : PrecEqPartition P Q) :
    P.encard = {q | q ∈ Q ∧ (q ∩ partitionDom P).Nonempty}.encard := by
  have himg : (fun q => q ∩ partitionDom P) '' {q | q ∈ Q ∧ (q ∩ partitionDom P).Nonempty} = P := by
    ext p
    constructor
    · rintro ⟨q, ⟨hq, a, haq, haP⟩, rfl⟩
      obtain ⟨p', hp', hap'⟩ := Set.mem_sUnion.mp haP
      obtain ⟨q', hq', hqp'⟩ := h p' hp'
      have haq' : a ∈ q' := by rw [← hqp'] at hap'; exact hap'.1
      obtain rfl := block_unique hQ hq' hq haq' haq
      show q' ∩ partitionDom P ∈ P
      rw [hqp']
      exact hp'
    · intro hp
      obtain ⟨q, hq, hqp⟩ := h p hp
      have hne : p.Nonempty := block_nonempty hP hp
      refine ⟨q, ⟨hq, ?_⟩, hqp⟩
      rw [hqp]
      exact hne
  have hinj : Set.InjOn (fun q => q ∩ partitionDom P)
      {q | q ∈ Q ∧ (q ∩ partitionDom P).Nonempty} := by
    rintro q₁ ⟨hq₁, a, haq₁, haP⟩ q₂ ⟨hq₂, -⟩ heq
    have : a ∈ q₂ ∩ partitionDom P := by
      have h' : a ∈ q₁ ∩ partitionDom P := ⟨haq₁, haP⟩
      simp only at heq
      rw [heq] at h'
      exact h'
    exact block_unique hQ hq₁ hq₂ haq₁ this.1
  calc P.encard = ((fun q => q ∩ partitionDom P) ''
        {q | q ∈ Q ∧ (q ∩ partitionDom P).Nonempty}).encard := by rw [himg]
    _ = _ := hinj.encard_image

private lemma meet_set_eq {Q : Set (Set ℕ)} (hQ : IsPartition Q) {D : Set ℕ} (hm : AllMeet Q D) :
    {q | q ∈ Q ∧ (q ∩ D).Nonempty} = Q := by
  ext q
  refine ⟨fun h => h.1, fun hq => ⟨hq, ?_⟩⟩
  have hne : q.Nonempty := block_nonempty hQ hq
  obtain ⟨x, hxq⟩ := hne
  obtain ⟨a, haD, q', hq', hxq', haq'⟩ := hm x (Set.mem_sUnion_of_mem hxq hq)
  obtain rfl := block_unique hQ hq' hq hxq' hxq
  exact ⟨a, haq', haD⟩


private lemma card_of_allMeet {P Q : Set (Set ℕ)} (hP : IsPartition P) (hQ : IsPartition Q)
    (h : PrecEqPartition P Q) (hm : AllMeet Q (partitionDom P)) : Q.encard = P.encard := by
  rw [encard_prec hP hQ h, meet_set_eq hQ hm]

private lemma allMeet_of_card {P Q : Set (Set ℕ)} (hP : IsPartition P) (hQ : IsPartition Q)
    (h : PrecEqPartition P Q) (hfin : P.Finite) (hc : Q.encard ≤ P.encard) :
    AllMeet Q (partitionDom P) := by
  set s := {q | q ∈ Q ∧ (q ∩ partitionDom P).Nonempty} with hs_def
  have hsub : s ⊆ Q := fun q hq => hq.1
  have hse : P.encard = s.encard := encard_prec hP hQ h
  have hsfin : s.Finite := Set.encard_ne_top_iff.mp (by rw [← hse]; exact hfin.encard_lt_top.ne)
  have hsQ : s = Q := hsfin.eq_of_subset_of_encard_le hsub (by rw [← hse]; exact hc)
  intro x hx
  obtain ⟨q, hq, hxq⟩ := Set.mem_sUnion.mp hx
  rw [← hsQ] at hq
  obtain ⟨hq, a, haq, haP⟩ := hq
  exact ⟨a, haP, q, hq, hxq, haq⟩

private lemma card_succ {P Q : Set (Set ℕ)} (hP : IsPartition P) (hQ : IsPartition Q)
    (h : PrecEqPartition P Q) {v : ℕ} (hv : v ∈ partitionDom Q)
    (hvP : ∀ a ∈ partitionDom P, ¬ PR Q v a)
    (hrest : ∀ x ∈ partitionDom Q, (∀ a ∈ partitionDom P, ¬ PR Q x a) → PR Q x v) :
    Q.encard = P.encard + 1 := by
  obtain ⟨qv, hqv, hvq⟩ := Set.mem_sUnion.mp hv
  set s := {q | q ∈ Q ∧ (q ∩ partitionDom P).Nonempty} with hs_def
  have hQs : Q = s ∪ {qv} := by
    ext q
    constructor
    · intro hq
      by_cases hm : (q ∩ partitionDom P).Nonempty
      · exact Or.inl ⟨hq, hm⟩
      · right
        obtain ⟨x, hxq⟩ := block_nonempty hQ hq
        have hxv : PR Q x v := hrest x (Set.mem_sUnion_of_mem hxq hq) (by
          rintro a haP ⟨q', hq', hxq', haq'⟩
          obtain rfl := block_unique hQ hq' hq hxq' hxq
          exact hm ⟨a, haq', haP⟩)
        obtain ⟨q', hq', hxq', hvq'⟩ := hxv
        rw [Set.mem_singleton_iff, block_unique hQ hq hq' hxq hxq',
          block_unique hQ hq' hqv hvq' hvq]
    · rintro (hq | hq)
      · exact hq.1
      · rw [Set.mem_singleton_iff.mp hq]
        exact hqv
  have hdisj : Disjoint s {qv} := by
    rw [Set.disjoint_singleton_right]
    rintro ⟨-, a, haq, haP⟩
    exact hvP a haP ⟨qv, hqv, hvq, haq⟩
  rw [hQs, Set.encard_union_eq hdisj, Set.encard_singleton, ← encard_prec hP hQ h]

private lemma var_of_card_succ {P Q : Set (Set ℕ)} (hP : IsPartition P) (hQ : IsPartition Q)
    (h : PrecEqPartition P Q) (hfin : P.Finite) (hc : Q.encard = P.encard + 1) :
    ∃ v ∈ partitionDom Q, (∀ a ∈ partitionDom P, ¬ PR Q v a) ∧
      ∀ x ∈ partitionDom Q, (∀ a ∈ partitionDom P, ¬ PR Q x a) → PR Q x v := by
  set s := {q | q ∈ Q ∧ (q ∩ partitionDom P).Nonempty} with hs_def
  have hsub : s ⊆ Q := fun q hq => hq.1
  have hse : P.encard = s.encard := encard_prec hP hQ h
  have hd := Set.encard_sdiff_add_encard_of_subset hsub
  obtain ⟨n, hn⟩ : ∃ n : ℕ, P.encard = n := ⟨_, hfin.encard_eq_coe⟩
  rw [← hse, hc, hn] at hd
  have h1 : (Q \ s).encard = 1 := by
    generalize (Q \ s).encard = k at hd
    induction k using ENat.recTopCoe with
    | top =>
      exfalso
      have : ((n + 1 : ℕ) : ℕ∞) = ⊤ := by push_cast; exact hd.symm
      exact ENat.natCast_ne_top _ this
    | coe k =>
      norm_cast at hd ⊢
      omega
  obtain ⟨qv, hqv⟩ := Set.encard_eq_one.mp h1
  have hqvQ : qv ∈ Q \ s := by rw [hqv]; exact Set.mem_singleton _
  obtain ⟨v, hvq⟩ := block_nonempty hQ hqvQ.1
  refine ⟨v, Set.mem_sUnion_of_mem hvq hqvQ.1, ?_, ?_⟩
  · rintro a haP ⟨q, hq, hvq', haq⟩
    obtain rfl := block_unique hQ hq hqvQ.1 hvq' hvq
    exact hqvQ.2 ⟨hq, a, haq, haP⟩
  · intro x hx hxP
    obtain ⟨q, hq, hxq⟩ := Set.mem_sUnion.mp hx
    have hqs : q ∈ Q \ s := ⟨hq, fun ⟨_, a, haq, haP⟩ => hxP a haP ⟨q, hq, hxq, haq⟩⟩
    rw [hqv, Set.mem_singleton_iff] at hqs
    subst hqs
    exact ⟨q, hq, hxq, hvq⟩

/-! ### Partitions of `ω`, block minima and restrictions -/

private lemma inf_part {X : Set (Set ℕ)} (hX : X ∈ omegaInfPartitions) : IsPartition X := hX.1.1

private lemma inf_dom {X : Set (Set ℕ)} (hX : X ∈ omegaInfPartitions) : partitionDom X = univ :=
  hX.1.2

private lemma inf_refl {X : Set (Set ℕ)} (hX : X ∈ omegaInfPartitions) (x : ℕ) : PR X x x :=
  PR.refl (by rw [inf_dom hX]; trivial)

/-- `e` is the least number of its block of `P`. -/
private def IsBM (P : Set (Set ℕ)) (e : ℕ) : Prop := ∀ y < e, ¬ PR P y e

private lemma bm_unbounded {X : Set (Set ℕ)} (hX : X ∈ omegaInfPartitions) (c : ℕ) :
    ∃ e, c ≤ e ∧ IsBM X e := by
  by_contra h
  simp only [not_exists, not_and] at h
  have key : ∀ x, ∃ a < c, PR X x a := by
    intro x
    induction x using Nat.strong_induction_on with
    | _ x ih =>
      by_cases hx : x < c
      · exact ⟨x, hx, inf_refl hX x⟩
      · have hnb := h x (not_lt.mp hx)
        simp only [IsBM, not_forall, not_not] at hnb
        obtain ⟨y, hyx, hy⟩ := hnb
        obtain ⟨a, hac, hya⟩ := ih y hyx
        exact ⟨a, hac, PR.trans (inf_part hX) hy.symm hya⟩
  apply hX.2
  apply ((Set.finite_Iio c).image (fun a => {y | PR X a y})).subset
  intro p hp
  obtain ⟨x, hxp⟩ := block_nonempty (inf_part hX) hp
  obtain ⟨a, hac, hxa⟩ := key x
  refine ⟨a, hac, ?_⟩
  have hap : a ∈ p := by
    obtain ⟨q, hq, hxq, haq⟩ := hxa
    rw [block_unique (inf_part hX) hp hq hxp hxq]
    exact haq
  exact (block_eq (inf_part hX) hp hap).symm

private lemma mem_inf_of {X : Set (Set ℕ)} (hX : IsPartition X) (hdom : partitionDom X = univ)
    (hbm : ∀ c, ∃ e, c ≤ e ∧ IsBM X e) : X ∈ omegaInfPartitions := by
  refine ⟨⟨hX, hdom⟩, ?_⟩
  have hinf : {e | IsBM X e}.Infinite := by
    apply Set.infinite_of_not_bddAbove
    rintro ⟨M, hM⟩
    obtain ⟨e, he, hbe⟩ := hbm (M + 1)
    have := hM hbe
    omega
  refine Set.infinite_of_injOn_mapsTo (f := fun e => {y | PR X e y}) ?_ ?_ hinf
  · intro e he e' he' heq
    simp only at heq
    have hee : PR X e e' := by
      have : e' ∈ {y | PR X e' y} := PR.refl (by rw [hdom]; trivial)
      rw [← heq] at this
      exact this
    by_contra hne
    rcases Nat.lt_or_gt_of_ne hne with hlt | hlt
    · exact he' e hlt hee
    · exact he e' hlt hee.symm
  · intro e _
    have hm : e ∈ partitionDom X := by rw [hdom]; trivial
    obtain ⟨q, hq, heq⟩ := Set.mem_sUnion.mp hm
    simp only
    rw [← block_eq hX hq heq]
    exact hq

/-- The least block minimum of `X` that is at least `c`. -/
private noncomputable def nextBM (X : Set (Set ℕ)) (c : ℕ) : ℕ := sInf {e | c ≤ e ∧ IsBM X e}

private lemma nextBM_spec {X : Set (Set ℕ)} (hX : X ∈ omegaInfPartitions) (c : ℕ) :
    c ≤ nextBM X c ∧ IsBM X (nextBM X c) :=
  Nat.sInf_mem (s := {e | c ≤ e ∧ IsBM X e}) (bm_unbounded hX c)

private lemma nextBM_le {X : Set (Set ℕ)} {c y : ℕ} (hcy : c ≤ y) (hy : IsBM X y) :
    nextBM X c ≤ y :=
  Nat.sInf_le ⟨hcy, hy⟩

private lemma reach_nextBM {X : Set (Set ℕ)} (hX : X ∈ omegaInfPartitions) (c : ℕ) :
    ∀ x < nextBM X c, ∃ a < c, PR X x a := by
  intro x
  induction x using Nat.strong_induction_on with
  | _ x ih =>
    intro hx
    by_cases hxc : x < c
    · exact ⟨x, hxc, inf_refl hX x⟩
    · have hnb : ¬ IsBM X x := fun hb => by
        have := nextBM_le (not_lt.mp hxc) hb
        omega
      simp only [IsBM, not_forall, not_not] at hnb
      obtain ⟨y, hyx, hy⟩ := hnb
      obtain ⟨a, hac, hya⟩ := ih y hyx (by omega)
      exact ⟨a, hac, PR.trans (inf_part hX) hy.symm hya⟩

/-- The restriction of `P` to the initial segment `e`. -/
private def restr (P : Set (Set ℕ)) (e : ℕ) : Set (Set ℕ) := ofRel (Iio e) (PR P)

private lemma restr_eqv {P : Set (Set ℕ)} (hP : IsPartition P) {e : ℕ}
    (he : Iio e ⊆ partitionDom P) : EqvOn (Iio e) (PR P) :=
  ⟨fun _ hx => PR.refl (he hx), fun _ _ _ _ h => h.symm,
    fun _ _ _ _ _ _ h1 h2 => h1.trans hP h2⟩

private lemma restr_PR {P : Set (Set ℕ)} (hP : IsPartition P) {e : ℕ}
    (he : Iio e ⊆ partitionDom P) {x y : ℕ} :
    PR (restr P e) x y ↔ x < e ∧ y < e ∧ PR P x y :=
  PR_ofRel (restr_eqv hP he)

private lemma restr_fin {P : Set (Set ℕ)} (hP : IsPartition P) {e : ℕ}
    (he : Iio e ⊆ partitionDom P) : restr P e ∈ omegaFinPartitions ∧ fd (restr P e) = e :=
  fin_of (isPartition_ofRel (restr_eqv hP he)) (dom_ofRel (restr_eqv hP he))

/-! ### `⊑` and `≼` for finite partitions -/

private lemma fin_part {S : Set (Set ℕ)} (hS : S ∈ omegaFinPartitions) : IsPartition S := hS.1

private lemma mem_dom_fin {S : Set (Set ℕ)} (hS : S ∈ omegaFinPartitions) {x : ℕ} :
    x ∈ partitionDom S ↔ x < fd S := by
  rw [dom_fin hS]
  rfl

private lemma coarser_fin {S Q : Set (Set ℕ)} (hS : S ∈ omegaFinPartitions) (hQ : IsPartition Q) :
    IsCoarserThan S Q ↔ ∀ x y, x < fd S → y < fd S → PR Q x y → PR S x y := by
  rw [coarser_iff (fin_part hS) hQ]
  simp only [mem_dom_fin hS]

private lemma prec_fin {S Q : Set (Set ℕ)} (hS : S ∈ omegaFinPartitions) (hQ : IsPartition Q) :
    PrecEqPartition S Q ↔ Iio (fd S) ⊆ partitionDom Q ∧
      ∀ x y, x < fd S → y < fd S → (PR S x y ↔ PR Q x y) := by
  rw [prec_iff (fin_part hS) hQ, dom_fin hS]
  rfl

private lemma prec_fin_inf {S X : Set (Set ℕ)} (hS : S ∈ omegaFinPartitions)
    (hX : X ∈ omegaInfPartitions) :
    PrecEqPartition S X ↔ ∀ x y, x < fd S → y < fd S → (PR S x y ↔ PR X x y) := by
  rw [prec_fin hS (inf_part hX), inf_dom hX]
  simp

private lemma prec_fin_fin {S T : Set (Set ℕ)} (hS : S ∈ omegaFinPartitions)
    (hT : T ∈ omegaFinPartitions) :
    PrecEqPartition S T ↔ fd S ≤ fd T ∧ ∀ x y, x < fd S → y < fd S → (PR S x y ↔ PR T x y) := by
  rw [prec_fin hS (fin_part hT), dom_fin hT, Set.Iio_subset_Iio_iff]

private lemma coarser_inf {Y X : Set (Set ℕ)} (hY : Y ∈ omegaInfPartitions) (hX : IsPartition X) :
    IsCoarserThan Y X ↔ ∀ x y, PR X x y → PR Y x y := by
  rw [coarser_iff (inf_part hY) hX, inf_dom hY]
  simp

/-- The relation of `S^*` below `fd S + 1`. -/
private lemma star_PR' {S : Set (Set ℕ)} {x y : ℕ} (hx : x < fd S) : PR (partitionStar S) x y ↔ PR S x y := by
  rw [star_PR]
  constructor
  · rintro (h | ⟨rfl, -⟩)
    · exact h
    · omega
  · exact Or.inl

private lemma not_PR_fd {S : Set (Set ℕ)} (hS : S ∈ omegaFinPartitions) {y : ℕ} :
    ¬ PR S y (fd S) := fun h => not_mem_dom_fd hS h.right

private lemma coarser_star {S Q : Set (Set ℕ)} (hS : S ∈ omegaFinPartitions) (hQ : IsPartition Q) :
    IsCoarserThan (partitionStar S) Q ↔
      (∀ x y, x < fd S → y < fd S → PR Q x y → PR S x y) ∧ ∀ y < fd S, ¬ PR Q y (fd S) := by
  rw [coarser_fin (star_fin hS).1 hQ, (star_fin hS).2]
  constructor
  · intro h
    refine ⟨fun x y hx hy hxy => (star_PR' hx).mp (h x y (by omega) (by omega) hxy), ?_⟩
    intro y hy hyd
    rcases star_PR.mp (h y (fd S) (by omega) (by omega) hyd) with h' | ⟨rfl, -⟩
    · exact not_PR_fd hS h'
    · omega
  · rintro ⟨h1, h2⟩ x y hx hy hxy
    rcases Nat.lt_or_ge x (fd S) with hx' | hx'
    · rcases Nat.lt_or_ge y (fd S) with hy' | hy'
      · exact (star_PR' hx').mpr (h1 x y hx' hy' hxy)
      · have : y = fd S := by omega
        subst this
        exact absurd hxy (h2 x hx')
    · have : x = fd S := by omega
      subst this
      rcases Nat.lt_or_ge y (fd S) with hy' | hy'
      · exact absurd hxy.symm (h2 y hy')
      · have : y = fd S := by omega
        subst this
        exact star_PR.mpr (Or.inr ⟨rfl, rfl⟩)

private lemma prec_star {S Q : Set (Set ℕ)} (hS : S ∈ omegaFinPartitions) (hQ : IsPartition Q) :
    PrecEqPartition (partitionStar S) Q ↔ Iio (fd S + 1) ⊆ partitionDom Q ∧
      (∀ x y, x < fd S → y < fd S → (PR S x y ↔ PR Q x y)) ∧ ∀ y < fd S, ¬ PR Q y (fd S) := by
  rw [prec_fin (star_fin hS).1 hQ, (star_fin hS).2]
  constructor
  · rintro ⟨hdom, h⟩
    refine ⟨hdom, fun x y hx hy => ?_, fun y hy hyd => ?_⟩
    · rw [← star_PR' hx]
      exact h x y (by omega) (by omega)
    · rcases star_PR.mp ((h y (fd S) (by omega) (by omega)).mpr hyd) with h' | ⟨rfl, -⟩
      · exact not_PR_fd hS h'
      · omega
  · rintro ⟨hdom, h1, h2⟩
    refine ⟨hdom, fun x y hx hy => ?_⟩
    rcases Nat.lt_or_ge x (fd S) with hx' | hx'
    · rcases Nat.lt_or_ge y (fd S) with hy' | hy'
      · rw [star_PR' hx']
        exact h1 x y hx' hy'
      · have : y = fd S := by omega
        subst this
        exact ⟨fun h => absurd h (by rw [star_PR]; rintro (h | ⟨rfl, -⟩); exact not_PR_fd hS h; omega),
          fun h => absurd h (h2 x hx')⟩
    · have : x = fd S := by omega
      subst this
      rcases Nat.lt_or_ge y (fd S) with hy' | hy'
      · refine ⟨fun h => absurd h ?_, fun h => absurd h.symm (h2 y hy')⟩
        rw [star_PR]
        rintro (h | ⟨-, rfl⟩)
        · exact not_PR_fd hS h.symm
        · omega
      · have : y = fd S := by omega
        subst this
        exact ⟨fun _ => PR.refl (hdom (by simp)), fun _ => star_PR.mpr (Or.inr ⟨rfl, rfl⟩)⟩

/-! ### Transitivity, extensions, meets and refinements -/

private lemma prec_trans {P Q R : Set (Set ℕ)} (hP : IsPartition P) (hQ : IsPartition Q)
    (hR : IsPartition R) (h1 : PrecEqPartition P Q) (h2 : PrecEqPartition Q R) :
    PrecEqPartition P R := by
  rw [prec_iff hP hQ] at h1
  rw [prec_iff hQ hR] at h2
  rw [prec_iff hP hR]
  refine ⟨h1.1.trans h2.1, fun x y hx hy => ?_⟩
  rw [h1.2 x y hx hy]
  exact h2.2 x y (h1.1 hx) (h1.1 hy)

private lemma coarser_trans {P Q R : Set (Set ℕ)} (hP : IsPartition P) (hQ : IsPartition Q)
    (hR : IsPartition R) (hdom : partitionDom P ⊆ partitionDom Q) (h1 : IsCoarserThan P Q)
    (h2 : IsCoarserThan Q R) : IsCoarserThan P R := by
  rw [coarser_iff hP hQ] at h1
  rw [coarser_iff hQ hR] at h2
  rw [coarser_iff hP hR]
  exact fun x y hx hy hxy => h1 x y hx hy (h2 x y (hdom hx) (hdom hy) hxy)

private lemma coarser_of_prec {P Q : Set (Set ℕ)} (hP : IsPartition P) (hQ : IsPartition Q)
    (h : PrecEqPartition P Q) : IsCoarserThan P Q := by
  rw [prec_iff hP hQ] at h
  rw [coarser_iff hP hQ]
  exact fun x y hx hy hxy => (h.2 x y hx hy).mpr hxy

private lemma coarser_refl {P : Set (Set ℕ)} (hP : IsPartition P) : IsCoarserThan P P := by
  rw [coarser_iff hP hP]
  exact fun _ _ _ _ h => h

private lemma prec_refl {P : Set (Set ℕ)} (hP : IsPartition P) : PrecEqPartition P P := by
  rw [prec_iff hP hP]
  exact ⟨subset_rfl, fun _ _ _ _ => Iff.rfl⟩

/-- The minimal extension of `P` along `X`: the restriction of `X` to its next block minimum. -/
private lemma ext_exists {X : Set (Set ℕ)} (hX : X ∈ omegaInfPartitions) {P : Set (Set ℕ)}
    (hP : P ∈ omegaFinPartitions) (hPX : PrecEqPartition P X) :
    ∃ T, T ∈ omegaFinPartitions ∧ fd P ≤ fd T ∧ PrecEqPartition P T ∧
      PrecEqPartition (partitionStar T) X ∧ T.encard = P.encard ∧ AllMeet T (Iio (fd P)) := by
  set e := nextBM X (fd P)
  have he : Iio e ⊆ partitionDom X := by rw [inf_dom hX]; exact Set.subset_univ _
  obtain ⟨hT, hTe⟩ := restr_fin (inf_part hX) he
  have hPX' := (prec_fin_inf hP hX).mp hPX
  have hspec := nextBM_spec hX (fd P)
  have hPT : PrecEqPartition P (restr X e) := by
    rw [prec_fin_fin hP hT, hTe]
    refine ⟨hspec.1, fun x y hx hy => ?_⟩
    rw [hPX' x y hx hy, restr_PR (inf_part hX) he]
    constructor
    · intro h
      exact ⟨by omega, by omega, h⟩
    · exact fun h => h.2.2
  have hmeet : AllMeet (restr X e) (Iio (fd P)) := by
    intro x hx
    rw [mem_dom_fin hT, hTe] at hx
    obtain ⟨a, hac, hxa⟩ := reach_nextBM hX (fd P) x hx
    exact ⟨a, hac, (restr_PR (inf_part hX) he).mpr ⟨hx, by omega, hxa⟩⟩
  refine ⟨restr X e, hT, by rw [hTe]; exact hspec.1, hPT, ?_, ?_, hmeet⟩
  · rw [prec_star hT (inf_part hX), hTe]
    refine ⟨by rw [inf_dom hX]; exact Set.subset_univ _, fun x y hx hy => ?_, fun y hy => hspec.2 y hy⟩
    rw [restr_PR (inf_part hX) he]
    exact ⟨fun h => h.2.2, fun h => ⟨hx, hy, h⟩⟩
  · apply card_of_allMeet (fin_part hP) (fin_part hT) hPT
    rw [dom_fin hP]
    exact hmeet

/-- The relation of the meet `F ⊓ Y` of a finite partition `F` with a partition `Y` finer than `F` on
`Dom(F)`. -/
private def mrel (F Y : Set (Set ℕ)) (x y : ℕ) : Prop :=
  PR Y x y ∨ ∃ a < fd F, ∃ b < fd F, PR Y a x ∧ PR Y b y ∧ PR F a b

/-- The meet `F ⊓ Y`. -/
private def meetP (F Y : Set (Set ℕ)) : Set (Set ℕ) := ofRel (partitionDom Y) (mrel F Y)

private lemma mrel_eqv {F Y : Set (Set ℕ)} (hF : F ∈ omegaFinPartitions) (hY : IsPartition Y)
    (hFY : ∀ x y, x < fd F → y < fd F → PR Y x y → PR F x y) :
    EqvOn (partitionDom Y) (mrel F Y) := by
  refine ⟨fun x hx => Or.inl (PR.refl hx), ?_, ?_⟩
  · rintro x y - - (h | ⟨a, ha, b, hb, hax, hby, hab⟩)
    · exact Or.inl h.symm
    · exact Or.inr ⟨b, hb, a, ha, hby, hax, hab.symm⟩
  · rintro x y z - - - (h1 | ⟨a, ha, b, hb, hax, hby, hab⟩) (h2 | ⟨a', ha', b', hb', hay, hbz, hab'⟩)
    · exact Or.inl (h1.trans hY h2)
    · exact Or.inr ⟨a', ha', b', hb', hay.trans hY h1.symm, hbz, hab'⟩
    · exact Or.inr ⟨a, ha, b, hb, hax, hby.trans hY h2, hab⟩
    · have hba : PR F b a' := hFY b a' hb ha' (hby.trans hY hay.symm)
      exact Or.inr ⟨a, ha, b', hb', hax, hbz, hab.trans (fin_part hF) (hba.trans (fin_part hF) hab')⟩

private lemma meet_PR {F Y : Set (Set ℕ)} (hF : F ∈ omegaFinPartitions) (hY : IsPartition Y)
    (hFY : ∀ x y, x < fd F → y < fd F → PR Y x y → PR F x y) {x y : ℕ} :
    PR (meetP F Y) x y ↔ x ∈ partitionDom Y ∧ y ∈ partitionDom Y ∧ mrel F Y x y :=
  PR_ofRel (mrel_eqv hF hY hFY)

private lemma meet_part {F Y : Set (Set ℕ)} (hF : F ∈ omegaFinPartitions) (hY : IsPartition Y)
    (hFY : ∀ x y, x < fd F → y < fd F → PR Y x y → PR F x y) : IsPartition (meetP F Y) :=
  isPartition_ofRel (mrel_eqv hF hY hFY)

private lemma meet_dom {F Y : Set (Set ℕ)} (hF : F ∈ omegaFinPartitions) (hY : IsPartition Y)
    (hFY : ∀ x y, x < fd F → y < fd F → PR Y x y → PR F x y) :
    partitionDom (meetP F Y) = partitionDom Y :=
  dom_ofRel (mrel_eqv hF hY hFY)

private lemma meet_prec {F Y : Set (Set ℕ)} (hF : F ∈ omegaFinPartitions) (hY : IsPartition Y)
    (hdom : Iio (fd F) ⊆ partitionDom Y)
    (hFY : ∀ x y, x < fd F → y < fd F → PR Y x y → PR F x y) :
    PrecEqPartition F (meetP F Y) := by
  rw [prec_fin hF (meet_part hF hY hFY), meet_dom hF hY hFY]
  refine ⟨hdom, fun x y hx hy => ?_⟩
  rw [meet_PR hF hY hFY]
  constructor
  · intro h
    exact ⟨hdom hx, hdom hy, Or.inr ⟨x, hx, y, hy, PR.refl (hdom hx), PR.refl (hdom hy), h⟩⟩
  · rintro ⟨-, -, h | ⟨a, ha, b, hb, hax, hby, hab⟩⟩
    · exact hFY x y hx hy h
    · exact ((hFY a x ha hx hax).symm.trans (fin_part hF) hab).trans (fin_part hF)
        (hFY b y hb hy hby)

private lemma meet_coarser {F Y : Set (Set ℕ)} (hF : F ∈ omegaFinPartitions) (hY : IsPartition Y)
    (hFY : ∀ x y, x < fd F → y < fd F → PR Y x y → PR F x y) :
    IsCoarserThan (meetP F Y) Y := by
  rw [coarser_iff (meet_part hF hY hFY) hY, meet_dom hF hY hFY]
  exact fun x y hx hy h => (meet_PR hF hY hFY).mpr ⟨hx, hy, Or.inl h⟩

private lemma meet_inf {F Y : Set (Set ℕ)} (hF : F ∈ omegaFinPartitions)
    (hY : Y ∈ omegaInfPartitions)
    (hFY : ∀ x y, x < fd F → y < fd F → PR Y x y → PR F x y) :
    meetP F Y ∈ omegaInfPartitions := by
  have hp := meet_part hF (inf_part hY) hFY
  refine mem_inf_of hp (by rw [meet_dom hF (inf_part hY) hFY, inf_dom hY]) fun c => ?_
  obtain ⟨e, he, hbe⟩ := bm_unbounded hY (max c (fd F))
  refine ⟨e, le_of_max_le_left he, fun y hy hye => ?_⟩
  rcases ((meet_PR hF (inf_part hY) hFY).mp hye).2.2 with h | ⟨a, ha, b, hb, hay, hbe', hab⟩
  · exact hbe y hy h
  · exact hbe b (lt_of_lt_of_le hb (le_of_max_le_right he)) hbe'

private lemma meet_isMeet {F Y : Set (Set ℕ)} (hF : F ∈ omegaFinPartitions)
    (hY : Y ∈ omegaInfPartitions)
    (hFY : ∀ x y, x < fd F → y < fd F → PR Y x y → PR F x y) :
    IsPartitionMeet F Y (meetP F Y) := by
  have hp := meet_part hF (inf_part hY) hFY
  have hd : partitionDom (meetP F Y) = univ := by
    rw [meet_dom hF (inf_part hY) hFY, inf_dom hY]
  refine ⟨hp, by rw [hd, inf_dom hY, Set.union_univ], ?_, meet_coarser hF (inf_part hY) hFY, ?_⟩
  · rw [coarser_iff hp (fin_part hF)]
    intro x y _ _ hxy
    have hx : x < fd F := (mem_dom_fin hF).mp hxy.left
    have hy : y < fd F := (mem_dom_fin hF).mp hxy.right
    exact (meet_PR hF (inf_part hY) hFY).mpr ⟨by rw [inf_dom hY]; trivial,
      by rw [inf_dom hY]; trivial, Or.inr ⟨x, hx, y, hy, inf_refl hY x, inf_refl hY y, hxy⟩⟩
  · intro R' hR' hdR hRF hRY
    rw [inf_dom hY, Set.union_univ] at hdR
    rw [coarser_iff hR' (fin_part hF)] at hRF
    rw [coarser_iff hR' (inf_part hY)] at hRY
    rw [coarser_iff hR' hp]
    have hall : ∀ z, z ∈ partitionDom R' := fun z => by rw [hdR]; trivial
    intro x y hx hy hxy
    rcases ((meet_PR hF (inf_part hY) hFY).mp hxy).2.2 with h | ⟨a, ha, b, hb, hax, hby, hab⟩
    · exact hRY x y hx hy h
    · have h1 := hRY a x (hall a) hx hax
      have h2 := hRF a b (hall a) (hall b) hab
      have h3 := hRY b y (hall b) hy hby
      exact (h1.symm.trans hR' h2).trans hR' h3

/-- The meet of a finite partition with a member of `C` lies in `C`. -/
private lemma meet_mem {C : Set (Set (Set ℕ))} (hC : IsRamseyPartitionFamily C)
    {F Y : Set (Set ℕ)} (hF : F ∈ omegaFinPartitions) (hY : Y ∈ C)
    (hFY : ∀ x y, x < fd F → y < fd F → PR Y x y → PR F x y) : meetP F Y ∈ C :=
  hC.1.2.2.2 F hF Y hY _ (meet_isMeet hF (hC.1.2.2.1 hY) hFY)

/-- The least number of the block of `x` in `P`. -/
private noncomputable def bmin (P : Set (Set ℕ)) (x : ℕ) : ℕ := sInf {y | PR P x y}

private lemma bmin_PR {P : Set (Set ℕ)} {x : ℕ} (hx : x ∈ partitionDom P) : PR P x (bmin P x) :=
  Nat.sInf_mem (s := {y | PR P x y}) ⟨x, PR.refl hx⟩

private lemma bmin_le_of {P : Set (Set ℕ)} {x y : ℕ} (h : PR P x y) : bmin P x ≤ y :=
  Nat.sInf_le h

private lemma bmin_le {P : Set (Set ℕ)} {x : ℕ} (hx : x ∈ partitionDom P) : bmin P x ≤ x :=
  bmin_le_of (PR.refl hx)

private lemma bmin_congr {P : Set (Set ℕ)} (hP : IsPartition P) {x y : ℕ} (h : PR P x y) :
    bmin P x = bmin P y := by
  unfold bmin
  congr 1
  ext z
  exact ⟨fun h' => h.symm.trans hP h', fun h' => h.trans hP h'⟩

private lemma bmin_bmin {P : Set (Set ℕ)} (hP : IsPartition P) {x : ℕ} (hx : x ∈ partitionDom P) :
    bmin P (bmin P x) = bmin P x :=
  (bmin_congr hP (bmin_PR hx)).symm

/-- The anchor used to refine a partition back to a stage `S`. -/
private noncomputable def beta (S X Z : Set (Set ℕ)) (x : ℕ) : ℕ :=
  if bmin X x < fd S then bmin X x else bmin Z x

/-- The relation of the refinement of `Z` by the stage `S` (with respect to `X`). -/
private def rrel (S X Z : Set (Set ℕ)) (x y : ℕ) : Prop :=
  PR Z x y ∧ (beta S X Z x < fd S → beta S X Z y < fd S → PR S (beta S X Z x) (beta S X Z y))

/-- The refinement of `Z` by the stage `S`: the blocks of `Z` that meet `Dom(S)` are split along `S`. -/
private def refineP (S X Z : Set (Set ℕ)) : Set (Set ℕ) := ofRel univ (rrel S X Z)

section Refine

variable {S X Z : Set (Set ℕ)} (hS : S ∈ omegaFinPartitions) (hX : X ∈ omegaInfPartitions)
  (hZ : Z ∈ omegaInfPartitions) (hZX : ∀ x y, PR X x y → PR Z x y)

include hX hZ hZX in
private lemma beta_PR (x : ℕ) : PR Z x (beta S X Z x) := by
  unfold beta
  split_ifs
  · exact hZX _ _ (bmin_PR (by rw [inf_dom hX]; trivial))
  · exact bmin_PR (by rw [inf_dom hZ]; trivial)

include hX hZ hZX in
private lemma beta_beta {x : ℕ} (hx : beta S X Z x < fd S) : beta S X Z (beta S X Z x) = beta S X Z x := by
  have hXd : ∀ z, z ∈ partitionDom X := fun z => by rw [inf_dom hX]; trivial
  have hZd : ∀ z, z ∈ partitionDom Z := fun z => by rw [inf_dom hZ]; trivial
  unfold beta at hx ⊢
  by_cases h1 : bmin X x < fd S
  · simp only [h1, ↓reduceIte, bmin_bmin (inf_part hX) (hXd x)]
  · simp only [h1, ↓reduceIte] at hx ⊢
    have hle : bmin Z (bmin Z x) ≤ bmin X (bmin Z x) :=
      bmin_le_of (hZX _ _ (bmin_PR (hXd _)))
    rw [bmin_bmin (inf_part hZ) (hZd x)] at hle
    have hge := bmin_le (P := X) (hXd (bmin Z x))
    have heq : bmin X (bmin Z x) = bmin Z x := le_antisymm hge hle
    simp only [heq, hx, ↓reduceIte]

include hX hZ hZX in
private lemma beta_congr {x y : ℕ} (h : PR X x y) : beta S X Z x = beta S X Z y := by
  unfold beta
  rw [bmin_congr (inf_part hX) h, bmin_congr (inf_part hZ) (hZX x y h)]

include hX hZ hZX in
private lemma beta_lt {x y : ℕ} (h : PR Z x y) (hx : beta S X Z x < fd S) : beta S X Z y < fd S := by
  have hZd : ∀ z, z ∈ partitionDom Z := fun z => by rw [inf_dom hZ]; trivial
  have h1 : PR Z y (beta S X Z x) := h.symm.trans (inf_part hZ) (beta_PR hX hZ hZX x)
  have h2 : bmin Z y ≤ beta S X Z x := bmin_le_of h1
  show (if bmin X y < fd S then bmin X y else bmin Z y) < fd S
  split_ifs with h3
  · exact h3
  · omega

include hS hX hZ hZX in
private lemma rrel_eqv : EqvOn univ (rrel S X Z) := by
  refine ⟨fun x _ => ⟨inf_refl hZ x, fun hx _ => PR.refl ((mem_dom_fin hS).mpr hx)⟩, ?_, ?_⟩
  · rintro x y - - ⟨h1, h2⟩
    exact ⟨h1.symm, fun hy hx => (h2 hx hy).symm⟩
  · rintro x y z - - - ⟨h1, h2⟩ ⟨h3, h4⟩
    refine ⟨h1.trans (inf_part hZ) h3, fun hx hz => ?_⟩
    have hy := beta_lt hX hZ hZX h1 hx
    exact (h2 hx hy).trans (fin_part hS) (h4 hy hz)

include hS hX hZ hZX in
private lemma refine_PR {x y : ℕ} : PR (refineP S X Z) x y ↔ rrel S X Z x y := by
  rw [refineP, PR_ofRel (rrel_eqv hS hX hZ hZX)]
  simp

include hS hX hZ hZX in
private lemma refine_part : IsPartition (refineP S X Z) :=
  isPartition_ofRel (rrel_eqv hS hX hZ hZX)

include hS hX hZ hZX in
private lemma refine_inf : refineP S X Z ∈ omegaInfPartitions := by
  have hp := isPartition_ofRel (rrel_eqv hS hX hZ hZX)
  refine mem_inf_of hp (dom_ofRel (rrel_eqv hS hX hZ hZX)) fun c => ?_
  obtain ⟨e, he, hbe⟩ := bm_unbounded hZ c
  exact ⟨e, he, fun y hy h => hbe y hy ((refine_PR hS hX hZ hZX).mp h).1⟩

include hS hX hZ hZX in
/-- `Z ⊑ R`, so `R` lies in `C` when `Z` does. -/
private lemma refine_finer : IsCoarserThan Z (refineP S X Z) := by
  rw [coarser_inf hZ (refine_part hS hX hZ hZX)]
  exact fun x y h => ((refine_PR hS hX hZ hZX).mp h).1

include hS hX hZ hZX in
private lemma refine_coarser : IsCoarserThan (refineP S X Z) X := by
  rw [coarser_inf (refine_inf hS hX hZ hZX) (inf_part hX)]
  intro x y h
  rw [refine_PR hS hX hZ hZX]
  refine ⟨hZX x y h, fun hx _ => ?_⟩
  rw [← beta_congr hX hZ hZX h]
  exact PR.refl ((mem_dom_fin hS).mpr hx)

include hS hX hZ hZX in
private lemma refine_prec (hSX : ∀ x y, x < fd S → y < fd S → (PR S x y ↔ PR X x y))
    (hSZ : ∀ x y, x < fd S → y < fd S → PR S x y → PR Z x y) :
    PrecEqPartition S (refineP S X Z) := by
  rw [prec_fin_inf hS (refine_inf hS hX hZ hZX)]
  have hXd : ∀ z, z ∈ partitionDom X := fun z => by rw [inf_dom hX]; trivial
  have hb : ∀ x, x < fd S → beta S X Z x = bmin X x ∧ PR S x (bmin X x) := by
    intro x hx
    have hle := bmin_le (P := X) (hXd x)
    refine ⟨by unfold beta; simp only [show bmin X x < fd S by omega, ↓reduceIte], ?_⟩
    exact (hSX x (bmin X x) hx (by omega)).mpr (bmin_PR (hXd x))
  intro x y hx hy
  rw [refine_PR hS hX hZ hZX]
  obtain ⟨hbx, hSx⟩ := hb x hx
  obtain ⟨hby, hSy⟩ := hb y hy
  unfold rrel
  rw [hbx, hby]
  constructor
  · intro h
    exact ⟨hSZ x y hx hy h, fun _ _ =>
      (hSx.symm.trans (fin_part hS) h).trans (fin_part hS) hSy⟩
  · rintro ⟨-, h⟩
    have h' := h (lt_of_le_of_lt (bmin_le (hXd x)) hx) (lt_of_le_of_lt (bmin_le (hXd y)) hy)
    exact (hSx.trans (fin_part hS) h').trans (fin_part hS) hSy.symm

include hS hX hZ hZX in
/-- A finite partition `U` that agrees with `Z` below `Dom(S)` and fits the refinement fits `Z`. -/
private lemma refine_fit {U : Set (Set ℕ)} (hU : U ∈ omegaFinPartitions) (hdU : fd S ≤ fd U)
    (hZU : ∀ x y, x < fd S → y < fd S → PR Z x y → PR U x y)
    (hfit : IsCoarserThan (partitionStar U) (refineP S X Z)) :
    IsCoarserThan (partitionStar U) Z := by
  have hR := refine_inf hS hX hZ hZX
  have hUs := star_fin hU
  rw [coarser_fin hUs.1 (inf_part hR), hUs.2] at hfit
  have key : ∀ x y, x < fd U + 1 → y < fd U + 1 → PR Z x y → PR (partitionStar U) x y := by
    intro x y hx hy hxy
    by_cases hbx : beta S X Z x < fd S
    · have hby := beta_lt hX hZ hZX hxy hbx
      have hxb : PR (partitionStar U) x (beta S X Z x) := by
        apply hfit x _ hx (by omega)
        rw [refine_PR hS hX hZ hZX]
        refine ⟨beta_PR hX hZ hZX x, fun _ _ => ?_⟩
        rw [beta_beta hX hZ hZX hbx]
        exact PR.refl ((mem_dom_fin hS).mpr hbx)
      have hyb : PR (partitionStar U) y (beta S X Z y) := by
        apply hfit y _ hy (by omega)
        rw [refine_PR hS hX hZ hZX]
        refine ⟨beta_PR hX hZ hZX y, fun _ _ => ?_⟩
        rw [beta_beta hX hZ hZX hby]
        exact PR.refl ((mem_dom_fin hS).mpr hby)
      have hbb : PR Z (beta S X Z x) (beta S X Z y) :=
        ((beta_PR hX hZ hZX x).symm.trans (inf_part hZ) hxy).trans (inf_part hZ) (beta_PR hX hZ hZX y)
      have hU' : PR (partitionStar U) (beta S X Z x) (beta S X Z y) :=
        (star_PR' (by omega)).mpr (hZU _ _ hbx hby hbb)
      exact (hxb.trans (star_isPartition hU) hU').trans (star_isPartition hU) hyb.symm
    · apply hfit x y hx hy
      rw [refine_PR hS hX hZ hZX]
      exact ⟨hxy, fun h => absurd h hbx⟩
  rw [coarser_star hU (inf_part hZ)]
  refine ⟨fun x y hx hy hxy => (star_PR' hx).mp (key x y (by omega) (by omega) hxy), ?_⟩
  intro y hy hyU
  rcases star_PR.mp (key y (fd U) (by omega) (by omega) hyU) with h | ⟨rfl, -⟩
  · exact not_PR_fd hU h
  · omega

end Refine

/-! ### Neighbourhoods -/

private lemma nbhd_sub {S Y X X' : Set (Set ℕ)} (hY : Y ∈ dualEllentuckNbhd S X)
    (hX : X ∈ omegaInfPartitions) (hX' : IsPartition X') (hXX : IsCoarserThan X X') :
    Y ∈ dualEllentuckNbhd S X' :=
  ⟨hY.1, hY.2.1, coarser_trans (inf_part hY.1) (inf_part hX) hX'
    (by rw [inf_dom hY.1, inf_dom hX]) hY.2.2 hXX⟩

private lemma fit_sub {U Y X : Set (Set ℕ)} (hU : U ∈ omegaFinPartitions)
    (hY : Y ∈ omegaInfPartitions) (hX : IsPartition X) (hUY : IsCoarserThan (partitionStar U) Y)
    (hYX : IsCoarserThan Y X) : IsCoarserThan (partitionStar U) X :=
  coarser_trans (star_isPartition hU) (inf_part hY) hX (by rw [inf_dom hY]; exact Set.subset_univ _)
    hUY hYX

private lemma star_sub {S U Y X : Set (Set ℕ)} {m : ℕ} (hU : U ∈ dualEllentuckStarNbhd S Y m)
    (hY : Y ∈ omegaInfPartitions) (hX : IsPartition X) (hYX : IsCoarserThan Y X) :
    U ∈ dualEllentuckStarNbhd S X m :=
  ⟨hU.1, hU.2.1, fit_sub hU.1.1 hY hX hU.2.2 hYX⟩

private lemma dense_mono {C : Set (Set (Set ℕ))} {S X X' : Set (Set ℕ)} {m : ℕ}
    {D : Set (Set (Set ℕ))} (h : IsCDense C S X m D) (hX' : X' ∈ omegaInfPartitions)
    (hX : IsPartition X) (hXX : IsCoarserThan X' X) : IsCDense C S X' m D :=
  fun Y hY => h Y ⟨nbhd_sub hY.1 hX' hX hXX, hY.2⟩

/-- A finite partition `S` with `S ≼ X` has an extension in `(S, X)^(|S|)*`, whose star is also `≼ X`. -/
private lemma star_nonempty {S X : Set (Set ℕ)} (hS : S ∈ omegaFinPartitions)
    (hX : X ∈ omegaInfPartitions) (hSX : PrecEqPartition S X) {m : ℕ} (hm : S.encard = m) :
    ∃ T ∈ dualEllentuckStarNbhd S X m, PrecEqPartition (partitionStar T) X ∧ fd S ≤ fd T ∧
      AllMeet T (Iio (fd S)) := by
  obtain ⟨T, hT, hle, hST, hTX, hc, hm'⟩ := ext_exists hX hS hSX
  exact ⟨T, ⟨⟨hT, by rw [hc, hm]⟩, hST, coarser_of_prec (star_isPartition hT) (inf_part hX) hTX⟩,
    hTX, hle, hm'⟩

private lemma encard_coe_of_fin {T : Set (Set ℕ)} (hT : T ∈ omegaFinPartitions) :
    ∃ k : ℕ, T.encard = k :=
  ⟨T.ncard, (finite_of_fin hT).cast_ncard_eq.symm⟩

private lemma mem_starLt {S T Y : Set (Set ℕ)} (hT : T ∈ omegaFinPartitions)
    (hST : PrecEqPartition S T) (hfit : IsCoarserThan (partitionStar T) Y) :
    T ∈ dualEllentuckStarNbhdLt S Y := by
  obtain ⟨k, hk⟩ := encard_coe_of_fin hT
  exact Set.mem_iUnion.mpr ⟨k, ⟨hT, hk⟩, hST, hfit⟩

/-! ### The partition game -/

/-- A legal Maiden move `(S', X')` answering Death's move `Y` in the position with finite part `S`. -/
private def LegalNext (C : Set (Set (Set ℕ))) (S Y S' X' : Set (Set ℕ)) : Prop :=
  S' ∈ omegaFinPartitions ∧ PrecEqPartition (partitionStar S) S' ∧ S'.encard = S.encard + 1 ∧
    IsCoarserThan (partitionStar S') Y ∧ X' ∈ dualEllentuckNbhd (partitionStar S') Y ∧ X' ∈ C

/-- The way the Ramsey property is used: a Maiden strategy that keeps an invariant is defeated by Death, so the
moves of some run that keeps the invariant have a common refinement `Z` in `C` lying in all their
neighbourhoods. -/
private lemma game_lemma {C : Set (Set (Set ℕ))} (hC : IsRamseyPartitionFamily C)
    (Inv : Set (Set ℕ) → Set (Set ℕ) → Prop)
    (Rel : Set (Set ℕ) → Set (Set ℕ) → Set (Set ℕ) → Set (Set ℕ) → Prop) {S0 X0 : Set (Set ℕ)}
    (h0 : S0 ∈ omegaFinPartitions ∧ X0 ∈ C ∧ IsDualEllentuckPair (partitionStar S0) X0)
    (hI0 : Inv S0 X0)
    (step : ∀ S X Y, Inv S X → Y ∈ dualEllentuckNbhd (partitionStar S) X ∩ C →
      ∃ S' X', LegalNext C S Y S' X' ∧ Inv S' X' ∧ Rel S X S' X') :
    ∃ M Xs : ℕ → Set (Set ℕ), ∃ Z, M 0 = S0 ∧ Xs 0 = X0 ∧ (∀ i, Inv (M i) (Xs i)) ∧
      (∀ i, ∃ Y, Y ∈ dualEllentuckNbhd (partitionStar (M i)) (Xs i) ∩ C ∧
        LegalNext C (M i) Y (M (i + 1)) (Xs (i + 1))) ∧
      (∀ i, Rel (M i) (Xs i) (M (i + 1)) (Xs (i + 1))) ∧
      Z ∈ C ∧ ∀ i, Z ∈ dualEllentuckNbhd (M i) (Xs i) := by
  classical
  let F : PartitionGameMove → Set (Set ℕ) → PartitionGameMove := fun m y =>
    if h : Inv m.1 m.2 ∧ y ∈ dualEllentuckNbhd (partitionStar m.1) m.2 ∩ C then
      ((step m.1 m.2 y h.1 h.2).choose, (step m.1 m.2 y h.1 h.2).choose_spec.choose)
    else (S0, X0)
  have hF : ∀ m y, Inv m.1 m.2 → y ∈ dualEllentuckNbhd (partitionStar m.1) m.2 ∩ C →
      LegalNext C m.1 y (F m y).1 (F m y).2 ∧ Inv (F m y).1 (F m y).2 ∧
        Rel m.1 m.2 (F m y).1 (F m y).2 := by
    intro m y h1 h2
    have h : Inv m.1 m.2 ∧ y ∈ dualEllentuckNbhd (partitionStar m.1) m.2 ∩ C := ⟨h1, h2⟩
    simp only [F, h, and_self, ↓reduceDIte]
    exact (step m.1 m.2 y h.1 h.2).choose_spec.choose_spec
  let σ : MaidenStrategy PartitionGameMove (Set (Set ℕ)) := fun h =>
    match h.getLast? with
    | none => (S0, X0)
    | some p => F p.1 p.2
  have hσ0 : ∀ r : Run PartitionGameMove (Set (Set ℕ)), σ (runHistory r 0) = (S0, X0) := by
    intro r
    simp [σ, runHistory]
  have hσs : ∀ (r : Run PartitionGameMove (Set (Set ℕ))) n,
      σ (runHistory r (n + 1)) = F (r n).1 (r n).2 := by
    intro r n
    simp [σ, runHistory, List.range_succ]
  obtain ⟨r, hfol, hdl, hwin⟩ : ∃ r, FollowsStrategy σ r ∧ partitionGameDeathLegal C r ∧
      (partitionGameLegal C r → partitionGameDeathWins C r) := by
    by_contra hne
    apply hC.2
    refine ⟨σ, fun r h1 h2 => ?_⟩
    by_contra h3
    exact hne ⟨r, h1, h2, fun hl => by_contra fun hw => h3 ⟨hl, hw⟩⟩
  have key : ∀ n, (∀ m ≤ n, partitionGameMaidenMoveLegal C r m) ∧ Inv (r n).1.1 (r n).1.2 := by
    intro n
    induction n with
    | zero =>
      have hr0 : (r 0).1 = (S0, X0) := (hfol 0).trans (hσ0 r)
      refine ⟨fun m hm => ?_, by rw [hr0]; exact hI0⟩
      obtain rfl : m = 0 := by omega
      show (r 0).1.1 ∈ omegaFinPartitions ∧ (r 0).1.2 ∈ C ∧
        IsDualEllentuckPair (partitionStar (r 0).1.1) (r 0).1.2
      rw [hr0]
      exact h0
    | succ n ih =>
      have hd := hdl n ih.1
      have hr : (r (n + 1)).1 = F (r n).1 (r n).2 := (hfol (n + 1)).trans (hσs r n)
      obtain ⟨hleg, hinv, -⟩ := hF (r n).1 (r n).2 ih.2 hd
      rw [← hr] at hleg hinv
      refine ⟨fun m hm => ?_, hinv⟩
      rcases Nat.lt_or_ge m (n + 1) with hlt | hge
      · exact ih.1 m (by omega)
      · obtain rfl : m = n + 1 := by omega
        exact hleg
  have hlegal : partitionGameLegal C r := fun n => ⟨(key n).1 n le_rfl, hdl n (key n).1⟩
  obtain ⟨Z, hZ, hZC⟩ := hwin hlegal
  have hRel : ∀ i, Rel (r i).1.1 (r i).1.2 (r (i + 1)).1.1 (r (i + 1)).1.2 := by
    intro i
    have hr : (r (i + 1)).1 = F (r i).1 (r i).2 := (hfol (i + 1)).trans (hσs r i)
    have := (hF (r i).1 (r i).2 (key i).2 (hdl i (key i).1)).2.2
    rw [← hr] at this
    exact this
  refine ⟨fun i => (r i).1.1, fun i => (r i).1.2, Z, ?_, ?_, fun i => (key i).2, fun i => ?_, hRel,
    hZC, fun i => Set.mem_iInter.mp hZ i⟩
  · show (r 0).1.1 = S0
    rw [(hfol 0).trans (hσ0 r)]
  · show (r 0).1.2 = X0
    rw [(hfol 0).trans (hσ0 r)]
  · exact ⟨(r i).2, hdl i (key i).1, (key (i + 1)).1 (i + 1) le_rfl⟩

/-- The block minima of the limit partition beyond the first move are the domains of the moves. -/
private lemma stage_lemma {M : ℕ → Set (Set ℕ)} (hM : ∀ i, M i ∈ omegaFinPartitions)
    (hstep : ∀ i, PrecEqPartition (partitionStar (M i)) (M (i + 1)) ∧
      (M (i + 1)).encard = (M i).encard + 1)
    {Z : Set (Set ℕ)} (hMZ : ∀ i, PrecEqPartition (M i) Z) (hZ : Z ∈ omegaInfPartitions) {e : ℕ}
    (he : fd (M 0) ≤ e) (hbm : IsBM Z e) : ∃ i, fd (M i) = e := by
  have hgrow : ∀ i, fd (M i) + 1 ≤ fd (M (i + 1)) := by
    intro i
    have := ((prec_fin_fin (star_fin (hM i)).1 (hM (i + 1))).mp (hstep i).1).1
    rw [(star_fin (hM i)).2] at this
    exact this
  have hbig : ∀ i, fd (M 0) + i ≤ fd (M i) := by
    intro i
    induction i with
    | zero => simp
    | succ i ih => have := hgrow i; omega
  have hex : ∃ i, e < fd (M (i + 1)) := ⟨e, by have := hbig (e + 1); omega⟩
  classical
  set i := Nat.find hex with hi
  have hi1 : e < fd (M (i + 1)) := Nat.find_spec hex
  have hi0 : fd (M i) ≤ e := by
    rcases Nat.eq_zero_or_pos i with h | h
    · rw [h]; exact he
    · obtain ⟨k, hk⟩ : ∃ k, i = k + 1 := ⟨i - 1, by omega⟩
      have := Nat.find_min hex (show k < i by omega)
      rw [hk]
      omega
  rcases Nat.lt_or_ge (fd (M i)) e with hlt | hge
  · exfalso
    have hall : AllMeet (M (i + 1)) (partitionDom (partitionStar (M i))) := by
      apply allMeet_of_card (star_isPartition (hM i)) (fin_part (hM (i + 1))) (hstep i).1
        (finite_of_fin (star_fin (hM i)).1)
      rw [(hstep i).2, encard_partitionStar (hM i)]
    obtain ⟨a, ha, hea⟩ := hall e ((mem_dom_fin (hM (i + 1))).mpr hi1)
    rw [star_dom (hM i), Set.mem_Iio] at ha
    have hZea : PR Z e a := ((prec_fin_inf (hM (i + 1)) hZ).mp (hMZ (i + 1)) e a hi1
      (by omega)).mp hea
    exact hbm a (by omega) hZea.symm
  · exact ⟨i, le_antisymm hi0 hge⟩

/-! ### Some colour class is dense -/

private lemma colour_dense_aux {C : Set (Set (Set ℕ))} (hC : IsRamseyPartitionFamily C)
    (r n : ℕ) (colour : Set (Set ℕ) → Fin r)
    (S₀ X₀ : Set (Set ℕ)) (hS₀ : IsDualEllentuckPair S₀ X₀) (hcard : S₀.encard = (n : ℕ∞))
    (hX₀ : X₀ ∈ C) :
    ∃ c : Fin r, ∃ X' ∈ dualEllentuckNbhd S₀ X₀ ∩ C,
      IsCDense C S₀ X' n {U | U ∈ omegaFiniteNBlocks n ∧ colour U = c} := by
  by_contra hcon
  simp only [not_exists, not_and] at hcon
  have hFY : ∀ x y, x < fd S₀ → y < fd S₀ → PR X₀ x y → PR S₀ x y :=
    (coarser_fin hS₀.1 (inf_part hS₀.2.1)).mp hS₀.2.2
  have hM := meet_inf hS₀.1 hS₀.2.1 hFY
  have hMnb : meetP S₀ X₀ ∈ dualEllentuckNbhd S₀ X₀ ∩ C :=
    ⟨⟨hM, meet_prec hS₀.1 (inf_part hS₀.2.1) (by rw [inf_dom hS₀.2.1]; exact Set.subset_univ _) hFY,
      meet_coarser hS₀.1 (inf_part hS₀.2.1) hFY⟩, meet_mem hC hS₀.1 hX₀ hFY⟩
  have key : ∀ t ≤ r, ∃ X' ∈ dualEllentuckNbhd S₀ X₀ ∩ C,
      ∀ c : Fin r, c.val < t → ∀ U ∈ dualEllentuckStarNbhd S₀ X' n, colour U ≠ c := by
    intro t
    induction t with
    | zero => exact fun _ => ⟨_, hMnb, fun c hc => absurd hc (Nat.not_lt_zero _)⟩
    | succ t ih =>
      intro ht
      obtain ⟨X', hX', hall⟩ := ih (by omega)
      have hnd := hcon ⟨t, by omega⟩ X' hX'
      simp only [IsCDense, not_forall, Set.not_nonempty_iff_eq_empty] at hnd
      obtain ⟨Y, hY, hempty⟩ := hnd
      have hYX : IsCoarserThan Y X' := hY.1.2.2
      refine ⟨Y, ⟨nbhd_sub hY.1 hX'.1.1 (inf_part hS₀.2.1) hX'.1.2.2, hY.2⟩, fun c hc U hU hcU => ?_⟩
      rcases Nat.lt_or_ge c.val t with hlt | hge
      · exact hall c hlt U (star_sub hU hY.1.1 (inf_part hX'.1.1) hYX) hcU
      · have hcv : c.val = t := by omega
        have hct : c = ⟨t, by omega⟩ := Fin.ext hcv
        have : U ∈ dualEllentuckStarNbhd S₀ Y n ∩
            {U | U ∈ omegaFiniteNBlocks n ∧ colour U = ⟨t, by omega⟩} :=
          ⟨hU, hU.1, hct ▸ hcU⟩
        rw [hempty] at this
        exact this
  obtain ⟨X', hX', hall⟩ := key r le_rfl
  obtain ⟨U, hU, -⟩ := star_nonempty hS₀.1 hX'.1.1 hX'.1.2.1 hcard
  exact hall (colour U) (colour U).isLt U hU rfl

/-! ### Claim 1 -/

private lemma memC_inf {C : Set (Set (Set ℕ))} (hC : IsRamseyPartitionFamily C) {X : Set (Set ℕ)}
    (hX : X ∈ C) : X ∈ omegaInfPartitions :=
  hC.1.2.1.1 hX

private lemma prec_star_self {S : Set (Set ℕ)} (hS : S ∈ omegaFinPartitions) :
    PrecEqPartition S (partitionStar S) := by
  rw [prec_fin_fin hS (star_fin hS).1, (star_fin hS).2]
  exact ⟨by omega, fun x y hx _ => (star_PR' hx).symm⟩

/-- The meet `F ⊓ Y` of a finite `F ⊑ Y` with `Y ∈ C` lies in `(F, Y)^ω ∩ C`. -/
private lemma meet_nbhd {C : Set (Set (Set ℕ))} (hC : IsRamseyPartitionFamily C)
    {F Y : Set (Set ℕ)} (hF : F ∈ omegaFinPartitions) (hY : Y ∈ C) (hFY : IsCoarserThan F Y) :
    meetP F Y ∈ dualEllentuckNbhd F Y ∩ C := by
  have hYi := memC_inf hC hY
  have h := (coarser_fin hF (inf_part hYi)).mp hFY
  exact ⟨⟨meet_inf hF hYi h, meet_prec hF (inf_part hYi)
    (by rw [inf_dom hYi]; exact Set.subset_univ _) h, meet_coarser hF (inf_part hYi) h⟩,
    meet_mem hC hF hY h⟩

private lemma pos_fd {S : Set (Set ℕ)} (hS : S ∈ omegaFinPartitions) (hne : S.Nonempty) :
    0 < fd S := by
  obtain ⟨p, hp⟩ := hne
  obtain ⟨x, hx⟩ := block_nonempty (fin_part hS) hp
  have := (mem_dom_fin hS).mp (Set.mem_sUnion_of_mem hx hp)
  omega

/-- Merging the blocks of `S` that do not meet `Dom(T)` into the block of `0` gives a coarsening of `S` with
as many blocks as `T`. -/
private lemma coarsen_exists {S T : Set (Set ℕ)} (hS : S ∈ omegaFinPartitions)
    (hT : T ∈ omegaFinPartitions) (hTS : PrecEqPartition T S) (hpos : 0 < fd T) :
    ∃ S', S' ∈ omegaFinPartitions ∧ fd S' = fd S ∧ PrecEqPartition T S' ∧ IsCoarserThan S' S ∧
      S'.encard = T.encard ∧ AllMeet S' (Iio (fd T)) := by
  classical
  have hTSd := (prec_fin_fin hT hS).mp hTS
  let g : ℕ → ℕ := fun x => if ∃ a < fd T, PR S x a then x else 0
  have hg : ∀ x, x < fd S → g x < fd S := by
    intro x hx
    simp only [g]
    split_ifs <;> omega
  have hgT : ∀ x, x < fd T → g x = x := by
    intro x hx
    have : ∃ a < fd T, PR S x a := ⟨x, hx, PR.refl ((mem_dom_fin hS).mpr (by omega))⟩
    simp only [g, this, ↓reduceIte]
  let r : ℕ → ℕ → Prop := fun x y => PR S (g x) (g y)
  have hr : EqvOn (Iio (fd S)) r :=
    ⟨fun x hx => PR.refl ((mem_dom_fin hS).mpr (hg x hx)), fun _ _ _ _ h => h.symm,
      fun _ _ _ _ _ _ h1 h2 => h1.trans (fin_part hS) h2⟩
  obtain ⟨hS', hfd⟩ := fin_of (isPartition_ofRel hr) (dom_ofRel hr)
  have hPR : ∀ x y, PR (ofRel (Iio (fd S)) r) x y ↔ x < fd S ∧ y < fd S ∧ PR S (g x) (g y) :=
    fun x y => PR_ofRel hr
  have hTS' : PrecEqPartition T (ofRel (Iio (fd S)) r) := by
    rw [prec_fin_fin hT hS', hfd]
    refine ⟨hTSd.1, fun x y hx hy => ?_⟩
    rw [hPR, hgT x hx, hgT y hy, hTSd.2 x y hx hy]
    exact ⟨fun h => ⟨by omega, by omega, h⟩, fun h => h.2.2⟩
  have hmeet : AllMeet (ofRel (Iio (fd S)) r) (Iio (fd T)) := by
    intro x hx
    rw [mem_dom_fin hS', hfd] at hx
    by_cases hex : ∃ a < fd T, PR S x a
    · obtain ⟨a, ha, hxa⟩ := hex
      refine ⟨a, ha, (hPR x a).mpr ⟨hx, by omega, ?_⟩⟩
      rw [hgT a ha]
      simp only [g, show ∃ a < fd T, PR S x a from ⟨a, ha, hxa⟩, ↓reduceIte]
      exact hxa
    · refine ⟨0, hpos, (hPR x 0).mpr ⟨hx, by omega, ?_⟩⟩
      rw [hgT 0 hpos]
      simp only [g, hex, ↓reduceIte]
      exact PR.refl ((mem_dom_fin hS).mpr (by omega))
  refine ⟨_, hS', hfd, hTS', ?_, ?_, hmeet⟩
  · rw [coarser_fin hS' (fin_part hS), hfd]
    intro x y hx hy hxy
    refine (hPR x y).mpr ⟨hx, hy, ?_⟩
    by_cases hex : ∃ a < fd T, PR S x a
    · have hey : ∃ a < fd T, PR S y a := by
        obtain ⟨a, ha, hxa⟩ := hex
        exact ⟨a, ha, hxy.symm.trans (fin_part hS) hxa⟩
      simp only [g, hex, hey, ↓reduceIte]
      exact hxy
    · have hey : ¬ ∃ a < fd T, PR S y a := by
        rintro ⟨a, ha, hya⟩
        exact hex ⟨a, ha, hxy.trans (fin_part hS) hya⟩
      simp only [g, hex, hey, ↓reduceIte]
      exact PR.refl ((mem_dom_fin hS).mpr (by omega))
  · apply card_of_allMeet (fin_part hT) (isPartition_ofRel hr) hTS'
    rw [dom_fin hT]
    exact hmeet

/-- A coarsening `S'` of `S` with the same domain fits every partition that `S` fits. -/
private lemma fit_of_coarser {S S' Y : Set (Set ℕ)} (hS : S ∈ omegaFinPartitions)
    (hS' : S' ∈ omegaFinPartitions) (hY : IsPartition Y) (hfd : fd S' = fd S)
    (hSS : IsCoarserThan S' S) (hfit : IsCoarserThan (partitionStar S) Y) :
    IsCoarserThan (partitionStar S') Y := by
  rw [coarser_star hS hY] at hfit
  rw [coarser_star hS' hY, hfd]
  rw [coarser_fin hS' (fin_part hS), hfd] at hSS
  exact ⟨fun x y hx hy h => hSS x y hx hy (hfit.1 x y hx hy h), hfit.2⟩

private lemma finiteBlockSet_mono {B S S' : Set (Set ℕ)} {j : ℕ} (hS : S ∈ omegaFinPartitions)
    (hS' : S' ∈ omegaFinPartitions) (hfd : fd S' = fd S) (hSS : IsCoarserThan S' S) :
    finiteBlockSet B S' j ⊆ finiteBlockSet B S j := by
  rintro V ⟨hV, hdom, hBV, hVS, hc⟩
  refine ⟨hV, by rw [hdom, dom_fin hS', dom_fin hS, hfd], hBV,
    coarser_trans hV.1 (fin_part hS') (fin_part hS) (le_of_eq hdom) hVS hSS, hc⟩

/-- Claim 1 of the proof, for a general base `B` and dense set `E`. -/
private lemma claim1 {C : Set (Set (Set ℕ))} (hC : IsRamseyPartitionFamily C)
    {B W : Set (Set ℕ)} (hB : B ∈ omegaFinPartitions) (hBpos : 0 < fd B) (hW : W ∈ C)
    (hBW : PrecEqPartition B W) (j : ℕ) (E : Set (Set (Set ℕ))) (hE : IsCDense C B W j E) :
    ∃ Z₀ ∈ dualEllentuckNbhd B W ∩ C, ∃ St ∈ dualEllentuckStarNbhdLt B Z₀,
      ∀ S ∈ dualEllentuckStarNbhdLt St Z₀, (finiteBlockSet B S j ∩ E).Nonempty := by
  by_contra H
  simp only [not_exists, not_and, not_forall, Set.not_nonempty_iff_eq_empty, exists_prop] at H
  have hWi := memC_inf hC hW
  -- the Maiden's bad answer
  have bad : ∀ Y ∈ dualEllentuckNbhd B W ∩ C, ∀ T, T ∈ omegaFinPartitions → PrecEqPartition B T →
      PrecEqPartition (partitionStar T) Y →
      ∃ S', S' ∈ omegaFinPartitions ∧ PrecEqPartition T S' ∧
        IsCoarserThan (partitionStar S') Y ∧ S'.encard = T.encard ∧
        finiteBlockSet B S' j ∩ E = ∅ ∧ AllMeet S' (Iio (fd T)) := by
    intro Y hY T hT hBT hTY
    have hYi := hY.1.1
    obtain ⟨S, hS, hSE⟩ := H Y hY T (mem_starLt hT hBT
      (coarser_of_prec (star_isPartition hT) (inf_part hYi) hTY))
    obtain ⟨k, hk⟩ := Set.mem_iUnion.mp hS
    obtain ⟨hSk, hTS, hSY⟩ := hk
    have hpos : 0 < fd T := lt_of_lt_of_le hBpos ((prec_fin_fin hB hT).mp hBT).1
    obtain ⟨S', hS', hfd, hTS', hSS, hc, hm⟩ := coarsen_exists hSk.1 hT hTS hpos
    refine ⟨S', hS', hTS', fit_of_coarser hSk.1 hS' (inf_part hYi) hfd hSS hSY, hc, ?_, hm⟩
    apply Set.eq_empty_of_subset_empty
    rw [← hSE]
    exact Set.inter_subset_inter_left _ (finiteBlockSet_mono hSk.1 hS' hfd hSS)
  let Inv : Set (Set ℕ) → Set (Set ℕ) → Prop := fun M X =>
    M ∈ omegaFinPartitions ∧ PrecEqPartition B M ∧ PrecEqPartition (partitionStar M) X ∧
      X ∈ dualEllentuckNbhd B W ∧ finiteBlockSet B M j ∩ E = ∅
  -- the first move
  obtain ⟨T₀, hT₀, -, hBT₀, hT₀W, -, hT₀m⟩ := ext_exists hWi hB hBW
  have hWnb : W ∈ dualEllentuckNbhd B W ∩ C := ⟨⟨hWi, hBW, coarser_refl (inf_part hWi)⟩, hW⟩
  obtain ⟨S0, hS0, hT₀S0, hS0W, -, hS0E, hS0m⟩ := bad W hWnb T₀ hT₀ hBT₀ hT₀W
  have hBS0 := prec_trans (fin_part hB) (fin_part hT₀) (fin_part hS0) hBT₀ hT₀S0
  obtain ⟨⟨hX0i, hS0X0, hX0W⟩, hX0C⟩ := meet_nbhd hC (star_fin hS0).1 hW hS0W
  have hBX0 : PrecEqPartition B (meetP (partitionStar S0) W) :=
    prec_trans (fin_part hB) (star_isPartition hS0) (inf_part hX0i)
      (prec_trans (fin_part hB) (fin_part hS0) (star_isPartition hS0) hBS0 (prec_star_self hS0))
      hS0X0
  have hI0 : Inv S0 (meetP (partitionStar S0) W) := ⟨hS0, hBS0, hS0X0, ⟨hX0i, hBX0, hX0W⟩, hS0E⟩
  have h0 : S0 ∈ omegaFinPartitions ∧ meetP (partitionStar S0) W ∈ C ∧
      IsDualEllentuckPair (partitionStar S0) (meetP (partitionStar S0) W) :=
    ⟨hS0, hX0C, (star_fin hS0).1, hX0i, coarser_of_prec (star_isPartition hS0) (inf_part hX0i) hS0X0⟩
  have step : ∀ S X Y, Inv S X → Y ∈ dualEllentuckNbhd (partitionStar S) X ∩ C →
      ∃ S' X', LegalNext C S Y S' X' ∧ Inv S' X' ∧ True := by
    rintro M X Y ⟨hM, hBM, hMX, hXnb, -⟩ ⟨⟨hYi, hMY, hYX⟩, hYC⟩
    obtain ⟨T, hT, -, hMT, hTY, hTc, -⟩ := ext_exists hYi (star_fin hM).1 hMY
    have hBT : PrecEqPartition B T := prec_trans (fin_part hB) (star_isPartition hM) (fin_part hT)
      (prec_trans (fin_part hB) (fin_part hM) (star_isPartition hM) hBM (prec_star_self hM)) hMT
    have hYW : IsCoarserThan Y W := coarser_trans (inf_part hYi) (inf_part hXnb.1) (inf_part hWi)
      (by rw [inf_dom hYi, inf_dom hXnb.1]) hYX hXnb.2.2
    have hBY : PrecEqPartition B Y := prec_trans (fin_part hB) (fin_part hT) (inf_part hYi) hBT
      (prec_trans (fin_part hT) (star_isPartition hT) (inf_part hYi) (prec_star_self hT) hTY)
    obtain ⟨S', hS', hTS', hS'Y, hS'c, hS'E, -⟩ := bad Y ⟨⟨hYi, hBY, hYW⟩, hYC⟩ T hT hBT hTY
    obtain ⟨⟨hXi, hS'X, hXY⟩, hXC⟩ := meet_nbhd hC (star_fin hS').1 hYC hS'Y
    have hBS' := prec_trans (fin_part hB) (fin_part hT) (fin_part hS') hBT hTS'
    refine ⟨S', _, ⟨hS', prec_trans (star_isPartition hM) (fin_part hT) (fin_part hS') hMT hTS',
      by rw [hS'c, hTc, encard_partitionStar hM], hS'Y, ⟨hXi, hS'X, hXY⟩, hXC⟩,
      ⟨hS', hBS', hS'X, ⟨hXi, ?_, ?_⟩, hS'E⟩, trivial⟩
    · exact prec_trans (fin_part hB) (star_isPartition hS') (inf_part hXi)
        (prec_trans (fin_part hB) (fin_part hS') (star_isPartition hS') hBS' (prec_star_self hS'))
        hS'X
    · exact coarser_trans (inf_part hXi) (inf_part hYi) (inf_part hWi)
        (by rw [inf_dom hXi, inf_dom hYi]) hXY hYW
  obtain ⟨M, Xs, Z, hM0, -, hInv, hleg, -, hZC, hZ⟩ :=
    game_lemma hC Inv (fun _ _ _ _ => True) h0 hI0 step
  have hZi := memC_inf hC hZC
  have hMZ : ∀ i, PrecEqPartition (M i) Z := fun i => (hZ i).2.1
  have hBZ : PrecEqPartition B Z :=
    prec_trans (fin_part hB) (fin_part (hInv 0).1) (inf_part hZi) (hInv 0).2.1 (hMZ 0)
  have hZW : IsCoarserThan Z W := coarser_trans (inf_part hZi) (inf_part (hInv 0).2.2.2.1.1)
    (inf_part hWi) (by rw [inf_dom hZi, inf_dom (hInv 0).2.2.2.1.1]) (hZ 0).2.2 (hInv 0).2.2.2.1.2.2
  obtain ⟨V, ⟨⟨hV, hVc⟩, hBV, hVZ⟩, hVE⟩ := hE Z ⟨⟨hZi, hBZ, hZW⟩, hZC⟩
  have hVZ' := (coarser_star hV (inf_part hZi)).mp hVZ
  have hBVd := ((prec_fin_fin hB hV).mp hBV).1
  -- the domain of `V` is a stage of the run
  have hge : fd (M 0) ≤ fd V := by
    by_contra hlt
    push Not at hlt
    rw [hM0] at hlt
    obtain ⟨a, ha, hVa⟩ := hS0m (fd V) ((mem_dom_fin hS0).mpr hlt)
    obtain ⟨b, hb, hab⟩ := hT₀m a ((mem_dom_fin hT₀).mpr ha)
    have hZ1 : PR Z (fd V) a := ((prec_fin_inf hS0 hZi).mp (hM0 ▸ hMZ 0) _ _ hlt
      ((mem_dom_fin hS0).mp hVa.right)).mp hVa
    have hT₀Z : PrecEqPartition T₀ Z := prec_trans (fin_part hT₀) (fin_part hS0) (inf_part hZi)
      hT₀S0 (hM0 ▸ hMZ 0)
    have hZ2 : PR Z a b := ((prec_fin_inf hT₀ hZi).mp hT₀Z _ _ ha
      ((mem_dom_fin hT₀).mp hab.right)).mp hab
    exact hVZ'.2 b (by simp only [Set.mem_Iio] at hb; omega) (hZ1.trans (inf_part hZi) hZ2).symm
  have hstep : ∀ i, PrecEqPartition (partitionStar (M i)) (M (i + 1)) ∧
      (M (i + 1)).encard = (M i).encard + 1 := by
    intro i
    obtain ⟨Y, -, hl⟩ := hleg i
    exact ⟨hl.2.1, hl.2.2.1⟩
  obtain ⟨i, hi⟩ := stage_lemma (fun i => (hInv i).1) hstep hMZ hZi hge hVZ'.2
  have hmem : V ∈ finiteBlockSet B (M i) j ∩ E := by
    refine ⟨⟨hV, by rw [dom_fin hV, dom_fin (hInv i).1, hi], hBV, ?_, hVc⟩, hVE⟩
    rw [coarser_fin hV (fin_part (hInv i).1)]
    intro x y hx hy hxy
    exact hVZ'.1 x y hx hy (((prec_fin_inf (hInv i).1 hZi).mp (hMZ i) x y (by omega) (by omega)).mp hxy)
  rw [(hInv i).2.2.2.2] at hmem
  exact hmem

/-! ### Claim 2: the Hales–Jewett step -/

private lemma bmin_isBM {X : Set (Set ℕ)} (hX : X ∈ omegaInfPartitions) (x : ℕ) :
    IsBM X (bmin X x) := by
  intro y hy hyb
  have hxy : PR X x y := (bmin_PR (by rw [inf_dom hX]; trivial)).trans (inf_part hX) hyb.symm
  have := bmin_le_of hxy
  omega

private lemma bmin_of_BM {X : Set (Set ℕ)} (hX : X ∈ omegaInfPartitions) {e : ℕ} (h : IsBM X e) :
    bmin X e = e := by
  have hle := bmin_le (P := X) (by rw [inf_dom hX]; trivial : e ∈ partitionDom X)
  by_contra hne
  exact h _ (by omega) (bmin_PR (by rw [inf_dom hX]; trivial : e ∈ partitionDom X)).symm

private lemma bmin_eq_iff {P : Set (Set ℕ)} (hP : IsPartition P) {x y : ℕ} (hx : x ∈ partitionDom P)
    (hy : y ∈ partitionDom P) : bmin P x = bmin P y ↔ PR P x y := by
  constructor
  · intro h
    have h1 := bmin_PR hx
    have h2 := bmin_PR hy
    rw [h] at h1
    exact h1.trans hP h2.symm
  · exact bmin_congr hP

/-- The partition of `e` given by the fibres of a function. -/
private lemma ofFun_spec {β : Type} (f : ℕ → β) (e : ℕ) :
    ofRel (Iio e) (fun x y => f x = f y) ∈ omegaFinPartitions ∧
      fd (ofRel (Iio e) (fun x y => f x = f y)) = e ∧
      ∀ x y, PR (ofRel (Iio e) (fun x y => f x = f y)) x y ↔ x < e ∧ y < e ∧ f x = f y := by
  have h : EqvOn (Iio e) (fun x y => f x = f y) :=
    ⟨fun _ _ => rfl, fun _ _ _ _ h => h.symm, fun _ _ _ _ _ _ h1 h2 => h1.trans h2⟩
  obtain ⟨h1, h2⟩ := fin_of (isPartition_ofRel h) (dom_ofRel h)
  exact ⟨h1, h2, fun x y => PR_ofRel h⟩

/-- If `B ≼ V` and `V` has as many blocks as `B`, every block of `V` meets `Dom(B)`. -/
private lemma allMeet_same {B V : Set (Set ℕ)} (hB : B ∈ omegaFinPartitions) (hV : IsPartition V)
    (hBV : PrecEqPartition B V) (hc : V.encard = B.encard) :
    ∀ x ∈ partitionDom V, ∃ b < fd B, PR V x b := by
  have := allMeet_of_card (fin_part hB) hV hBV (finite_of_fin hB) (le_of_eq hc)
  rw [dom_fin hB] at this
  exact this

/-- Claim 2 of the proof (via the Hales–Jewett Theorem): if every finite partition extending `St` and fitting
`Z₀` has a `j`-block coarsening extending `B` in `E`, then some `(j+1)`-block partition fitting `Z₀` has all of
its `j`-block coarsenings extending `B` in `E`. -/
private lemma claim2 {B St Z₀ : Set (Set ℕ)} {j : ℕ} (E : Set (Set (Set ℕ)))
    (hB : B ∈ omegaFinPartitions) (hBj : B.encard = j) (hSt : St ∈ omegaFinPartitions)
    (hBSt : PrecEqPartition B St) (hZ : Z₀ ∈ omegaInfPartitions)
    (hStZ : PrecEqPartition (partitionStar St) Z₀)
    (P1 : ∀ S ∈ dualEllentuckStarNbhdLt St Z₀, (finiteBlockSet B S j ∩ E).Nonempty) :
    ∃ U ∈ dualEllentuckStarNbhd B Z₀ (j + 1), ∀ V ∈ finiteBlockSet B U j, V ∈ E := by
  classical
  set a := fd St with ha
  have hZp := inf_part hZ
  have hZd : ∀ z, z ∈ partitionDom Z₀ := fun z => by rw [inf_dom hZ]; trivial
  have hStd : ∀ z, z ∈ partitionDom St ↔ z < a := fun z => mem_dom_fin hSt
  have hBStd := (prec_fin_fin hB hSt).mp hBSt
  have hStZ' : ∀ x y, x < a → y < a → (PR St x y ↔ PR Z₀ x y) :=
    (prec_fin_inf hSt hZ).mp (prec_trans (fin_part hSt) (star_isPartition hSt) hZp
      (prec_star_self hSt) hStZ)
  have hbmZ : ∀ x, bmin Z₀ x ≤ x := fun x => bmin_le (hZd x)
  -- the block minima of `Z₀` from `a` on
  let p : ℕ → Prop := fun e => a ≤ e ∧ IsBM Z₀ e
  have hpinf : (Set.ofPred p).Infinite := by
    apply Set.infinite_of_not_bddAbove
    rintro ⟨M, hM⟩
    obtain ⟨e, he, hbe⟩ := bm_unbounded hZ (max a (M + 1))
    have := hM (show p e from ⟨le_of_max_le_left he, hbe⟩)
    have := le_of_max_le_right he
    omega
  -- the alphabet (blocks of `St`, by their minima) and the colours (`j`-block coarsenings of `St`)
  let A : Set ℕ := {c | c < a ∧ bmin St c = c}
  have : Finite A := ((Set.finite_Iio a).subset fun c (hc : c ∈ A) => hc.1).to_subtype
  let K : Set (Set (Set ℕ)) := finiteBlockSet B St j
  have hKfin : K.Finite := by
    apply ((Set.finite_Iio a).finite_subsets.finite_subsets).subset
    intro ρ hρ b hb
    have : b ⊆ partitionDom ρ := Set.subset_sUnion_of_mem hb
    rw [hρ.2.1, dom_fin hSt] at this
    exact this
  have : Finite K := hKfin.to_subtype
  obtain ⟨ι, hιf, hι⟩ := Combinatorics.Line.exists_mono_in_high_dimension A K
  set l := Fintype.card ι
  let eqv : ι ≃ Fin l := Fintype.equivFin ι
  set e := Nat.nth p l with he_def
  have hpe : p e := Nat.nth_mem_of_infinite hpinf l
  have hcount : ∀ m, p m → m < e → Nat.count p m < l := by
    intro m hm hme
    have := Nat.count_strict_mono hm hme
    rwa [Nat.count_nth_of_infinite hpinf] at this
  have hbmin_p : ∀ x, a ≤ bmin Z₀ x → p (bmin Z₀ x) := fun x h => ⟨h, bmin_isBM hZ x⟩
  have hcnt : ∀ x, x < e → a ≤ bmin Z₀ x → Nat.count p (bmin Z₀ x) < l :=
    fun x hx h => hcount _ (hbmin_p x h) (lt_of_le_of_lt (hbmZ x) hx)
  -- the partition `W w` of `e` given by a word `w`
  obtain ⟨G, hG1, hG2⟩ : ∃ G : (ι → A) → ℕ → ℕ, (∀ w m, m < a → G w m = bmin St m) ∧
      ∀ w m (h : Nat.count p m < l), a ≤ m → G w m = (w (eqv.symm ⟨_, h⟩)).val :=
    ⟨fun w m => if m < a then bmin St m else
        if h : Nat.count p m < l then (w (eqv.symm ⟨_, h⟩)).val else 0,
      fun w m hm => by simp [hm], fun w m h hm => by simp [h, not_lt.mpr hm]⟩
  let W : (ι → A) → Set (Set ℕ) := fun w => ofRel (Iio e) (fun x y => G w (bmin Z₀ x) = G w (bmin Z₀ y))
  have hW : ∀ w, W w ∈ omegaFinPartitions ∧ fd (W w) = e ∧
      ∀ x y, PR (W w) x y ↔ x < e ∧ y < e ∧ G w (bmin Z₀ x) = G w (bmin Z₀ y) :=
    fun w => ofFun_spec (fun x => G w (bmin Z₀ x)) e
  have hae : a ≤ e := hpe.1
  -- below `a`, the label of `x` is the minimum of its block in `St`
  have hlow : ∀ w x, x < a → G w (bmin Z₀ x) = bmin St x := by
    intro w x hx
    rw [hG1 w _ (lt_of_le_of_lt (hbmZ x) hx)]
    apply bmin_congr (fin_part hSt)
    exact (hStZ' _ _ (lt_of_le_of_lt (hbmZ x) hx) hx).mpr (bmin_PR (hZd x)).symm
  have hStW : ∀ w, PrecEqPartition St (W w) := by
    intro w
    rw [prec_fin_fin hSt (hW w).1, (hW w).2.1]
    refine ⟨hae, fun x y hx hy => ?_⟩
    rw [(hW w).2.2, hlow w x hx, hlow w y hy, bmin_eq_iff (fin_part hSt) ((hStd x).mpr hx)
      ((hStd y).mpr hy)]
    exact ⟨fun h => ⟨by omega, by omega, h⟩, fun h => h.2.2⟩
  have hWfit : ∀ w, IsCoarserThan (partitionStar (W w)) Z₀ := by
    intro w
    rw [coarser_star (hW w).1 hZp, (hW w).2.1]
    refine ⟨fun x y hx hy hxy => (hW w).2.2 x y |>.mpr ⟨hx, hy, by rw [bmin_congr hZp hxy]⟩,
      fun y hy => hpe.2 y hy⟩
  have hWmem : ∀ w, W w ∈ dualEllentuckStarNbhdLt St Z₀ :=
    fun w => mem_starLt (hW w).1 (hStW w) (hWfit w)
  -- the colour of a word: the trace on `a` of a chosen coarsening in `E`
  let Vc : (ι → A) → Set (Set ℕ) := fun w => (P1 (W w) (hWmem w)).some
  have hVc : ∀ w, Vc w ∈ finiteBlockSet B (W w) j ∩ E := fun w => (P1 (W w) (hWmem w)).some_mem
  have hVcd : ∀ w, Iio a ⊆ partitionDom (Vc w) := by
    intro w z hz
    rw [(hVc w).1.2.1, dom_fin (hW w).1, (hW w).2.1]
    exact lt_of_lt_of_le hz hae
  have htrace : ∀ w, restr (Vc w) a ∈ K := by
    intro w
    obtain ⟨⟨hV, hVd, hBV, hVW, hVc'⟩, -⟩ := hVc w
    obtain ⟨hR, hRd⟩ := restr_fin hV.1 (hVcd w)
    have hRPR : ∀ x y, PR (restr (Vc w) a) x y ↔ x < a ∧ y < a ∧ PR (Vc w) x y :=
      fun x y => restr_PR hV.1 (hVcd w)
    have hBR : PrecEqPartition B (restr (Vc w) a) := by
      rw [prec_fin_fin hB hR, hRd]
      refine ⟨hBStd.1, fun x y hx hy => ?_⟩
      rw [((prec_fin hB hV.1).mp hBV).2 x y hx hy, hRPR]
      exact ⟨fun h => ⟨by omega, by omega, h⟩, fun h => h.2.2⟩
    refine ⟨hR, by rw [dom_fin hR, dom_fin hSt, hRd], hBR, ?_, ?_⟩
    · rw [coarser_fin hR (fin_part hSt), hRd]
      intro x y hx hy hxy
      rw [coarser_iff hV.1 (fin_part (hW w).1)] at hVW
      refine (hRPR x y).mpr ⟨hx, hy, hVW x y (hVcd w hx) (hVcd w hy) ?_⟩
      exact ((prec_fin_fin hSt (hW w).1).mp (hStW w)).2 x y hx hy |>.mp hxy
    · rw [card_of_allMeet (fin_part hB) hR.1 hBR, hBj]
      rw [dom_fin hB]
      intro x hx
      rw [mem_dom_fin hR, hRd] at hx
      obtain ⟨b, hb, hxb⟩ := allMeet_same hB hV.1 hBV (by rw [hVc', hBj]) x (hVcd w hx)
      exact ⟨b, hb, (hRPR x b).mpr ⟨hx, by omega, hxb⟩⟩
  let col : (ι → A) → K := fun w => ⟨restr (Vc w) a, htrace w⟩
  obtain ⟨L, ρ, hL⟩ := hι col
  -- the partition `U` given by the line `L`
  have hρ := ρ.2
  obtain ⟨hρf, hρd, hBρ, hρSt, hρc⟩ := hρ
  have hρd' : fd ρ.1 = a := by
    show (partitionDom ρ.1).ncard = a
    rw [hρd, dom_fin hSt]
    simp [ha]
  have hρPR : ∀ x y, x < a → y < a → PR St x y → PR ρ.1 x y := by
    rw [coarser_fin hρf (fin_part hSt), hρd'] at hρSt
    exact hρSt
  have hρdom : ∀ z, z ∈ partitionDom ρ.1 ↔ z < a := fun z => by rw [mem_dom_fin hρf, hρd']
  obtain ⟨H, hH1, hH2⟩ : ∃ H : ℕ → Option ℕ, (∀ m, m < a → H m = some (bmin ρ.1 m)) ∧
      ∀ m (h : Nat.count p m < l), a ≤ m →
        H m = (L.idxFun (eqv.symm ⟨_, h⟩)).map (fun s => bmin ρ.1 s.val) :=
    ⟨fun m => if m < a then some (bmin ρ.1 m) else
        if h : Nat.count p m < l then (L.idxFun (eqv.symm ⟨_, h⟩)).map (fun s => bmin ρ.1 s.val)
        else none,
      fun m hm => by simp [hm], fun m h hm => by simp [h, not_lt.mpr hm]⟩
  set U := ofRel (Iio e) (fun x y => H (bmin Z₀ x) = H (bmin Z₀ y)) with hU_def
  obtain ⟨hUf, hUd, hUPR⟩ := ofFun_spec (fun x => H (bmin Z₀ x)) e
  have hHlow : ∀ x, x < a → H (bmin Z₀ x) = some (bmin ρ.1 x) := by
    intro x hx
    rw [hH1 _ (lt_of_le_of_lt (hbmZ x) hx)]
    congr 1
    apply bmin_congr hρf.1
    exact hρPR _ _ (lt_of_le_of_lt (hbmZ x) hx) hx
      ((hStZ' _ _ (lt_of_le_of_lt (hbmZ x) hx) hx).mpr (bmin_PR (hZd x)).symm)
  have hρU : PrecEqPartition ρ.1 U := by
    rw [prec_fin_fin hρf hUf, hρd', hUd]
    refine ⟨hae, fun x y hx hy => ?_⟩
    rw [hUPR, hHlow x hx, hHlow y hy, Option.some_inj,
      bmin_eq_iff hρf.1 ((hρdom x).mpr hx) ((hρdom y).mpr hy)]
    exact ⟨fun h => ⟨by omega, by omega, h⟩, fun h => h.2.2⟩
  have hBU : PrecEqPartition B U := prec_trans (fin_part hB) hρf.1 hUf.1 hBρ hρU
  have hUfit : IsCoarserThan (partitionStar U) Z₀ := by
    rw [coarser_star hUf hZp, hUd]
    exact ⟨fun x y hx hy hxy => (hUPR x y).mpr ⟨hx, hy, by rw [bmin_congr hZp hxy]⟩,
      fun y hy => hpe.2 y hy⟩
  -- the variable block
  obtain ⟨i₀, hi₀⟩ := L.proper
  set v := Nat.nth p (eqv i₀) with hv_def
  have hpv : p v := Nat.nth_mem_of_infinite hpinf _
  have hve : v < e := (Nat.nth_lt_nth hpinf).mpr (eqv i₀).isLt
  have hbv : bmin Z₀ v = v := bmin_of_BM hZ hpv.2
  have hidx : ∀ x (h : Nat.count p (bmin Z₀ x) < l), bmin Z₀ x = v →
      eqv.symm ⟨_, h⟩ = i₀ := by
    intro x h hx
    have : (⟨Nat.count p (bmin Z₀ x), h⟩ : Fin l) = eqv i₀ := by
      ext
      simp only
      rw [hx, hv_def, Nat.count_nth_of_infinite hpinf]
    rw [this, Equiv.symm_apply_apply]
  have hHv : H (bmin Z₀ v) = none := by
    have hc := hcnt v hve (by rw [hbv]; exact hpv.1)
    rw [hH2 _ hc (by rw [hbv]; exact hpv.1), hidx v hc hbv, hi₀]
    rfl
  -- every number below `e` is related in `U` to a number below `a` or to `v`
  have hUrep : ∀ x, x < e → (∃ t < a, PR U x t) ∨ PR U x v := by
    intro x hx
    rcases Nat.lt_or_ge (bmin Z₀ x) a with hlt | hge
    · left
      refine ⟨bmin Z₀ x, hlt, (hUPR _ _).mpr ⟨hx, by omega, ?_⟩⟩
      rw [bmin_bmin hZp (hZd x)]
    · have hc := hcnt x hx hge
      cases hs : L.idxFun (eqv.symm ⟨_, hc⟩) with
      | none =>
        right
        refine (hUPR _ _).mpr ⟨hx, hve, ?_⟩
        rw [hHv, hH2 _ hc hge, hs]
        rfl
      | some s =>
        left
        refine ⟨s.val, s.2.1, (hUPR _ _).mpr ⟨hx, by have := s.2.1; omega, ?_⟩⟩
        rw [hH2 _ hc hge, hs, hHlow _ s.2.1]
        rfl
  have hUc : U.encard = (j : ℕ∞) + 1 := by
    rw [card_succ hρf.1 hUf.1 hρU (v := v) ((mem_dom_fin hUf).mpr (by rw [hUd]; exact hve)) ?_ ?_,
      hρc]
    · intro t ht hvt
      rw [hρdom] at ht
      have := ((hUPR _ _).mp hvt).2.2
      rw [hHv, hHlow t ht] at this
      simp at this
    · intro x hx hxP
      rw [mem_dom_fin hUf, hUd] at hx
      rcases hUrep x hx with ⟨t, ht, hxt⟩ | h
      · exact absurd hxt (hxP t ((hρdom t).mpr ht))
      · exact h
  refine ⟨U, ⟨⟨hUf, hUc⟩, hBU, hUfit⟩, ?_⟩
  -- every `j`-block coarsening of `U` extending `B` is the chosen coarsening for a point of the line
  rintro V ⟨hV, hVd, hBV, hVU, hVc'⟩
  have hVdom : ∀ z, z ∈ partitionDom V ↔ z < e := fun z => by rw [hVd, mem_dom_fin hUf, hUd]
  have hVU' : ∀ x y, x < e → y < e → PR U x y → PR V x y := by
    rw [coarser_iff hV.1 hUf.1] at hVU
    exact fun x y hx hy h => hVU x y ((hVdom x).mpr hx) ((hVdom y).mpr hy) h
  have hVmeet := allMeet_same hB hV.1 hBV (by rw [hVc', hBj])
  obtain ⟨b₀, hb₀, hvb₀⟩ := hVmeet v ((hVdom v).mpr hve)
  have hb₀a : b₀ < a := lt_of_lt_of_le hb₀ hBStd.1
  let c : A := ⟨bmin St b₀, lt_of_le_of_lt (bmin_le ((hStd b₀).mpr hb₀a)) hb₀a,
    bmin_bmin (fin_part hSt) ((hStd b₀).mpr hb₀a)⟩
  have hcol : restr (Vc (L c)) a = ρ.1 := by
    have := congrArg Subtype.val (hL c)
    exact this
  set V' := Vc (L c) with hV'_def
  obtain ⟨⟨hV', hV'd, hBV', hV'W, hV'c⟩, hV'E⟩ := hVc (L c)
  have hV'dom : ∀ z, z ∈ partitionDom V' ↔ z < e := fun z => by
    rw [hV'd, mem_dom_fin (hW (L c)).1, (hW (L c)).2.1]
  have hV'W' : ∀ x y, x < e → y < e → PR (W (L c)) x y → PR V' x y := by
    rw [coarser_iff hV'.1 (fin_part (hW (L c)).1)] at hV'W
    exact fun x y hx hy h => hV'W x y ((hV'dom x).mpr hx) ((hV'dom y).mpr hy) h
  -- the representative below `a` of a number below `e`
  have hrep : ∀ x, x < e → ∃ t < a, PR V x t ∧ PR V' x t := by
    intro x hx
    rcases Nat.lt_or_ge (bmin Z₀ x) a with hlt | hge
    · refine ⟨bmin Z₀ x, hlt, hVU' _ _ hx (by omega) ((hUPR _ _).mpr ⟨hx, by omega, ?_⟩),
        hV'W' _ _ hx (by omega) ((hW (L c)).2.2 _ _ |>.mpr ⟨hx, by omega, ?_⟩)⟩
      · rw [bmin_bmin hZp (hZd x)]
      · rw [bmin_bmin hZp (hZd x)]
    · have hc := hcnt x hx hge
      cases hs : L.idxFun (eqv.symm ⟨_, hc⟩) with
      | none =>
        refine ⟨b₀, hb₀a, ?_, ?_⟩
        · have hxv : PR U x v := (hUPR _ _).mpr ⟨hx, hve, by rw [hHv, hH2 _ hc hge, hs]; rfl⟩
          exact (hVU' _ _ hx hve hxv).trans hV.1 hvb₀
        · refine hV'W' _ _ hx (by omega) ((hW (L c)).2.2 _ _ |>.mpr ⟨hx, by omega, ?_⟩)
          rw [hG2 _ _ hc hge, hlow _ _ hb₀a]
          simp [hs, c]
      | some s =>
        have hsa := s.2.1
        refine ⟨s.val, hsa, ?_, ?_⟩
        · refine hVU' _ _ hx (by omega) ((hUPR _ _).mpr ⟨hx, by omega, ?_⟩)
          rw [hH2 _ hc hge, hs, hHlow _ hsa]
          rfl
        · refine hV'W' _ _ hx (by omega) ((hW (L c)).2.2 _ _ |>.mpr ⟨hx, by omega, ?_⟩)
          rw [hG2 _ _ hc hge, hlow _ _ hsa]
          simp [hs, s.2.2]
  -- below `a`, both `V` and `V'` agree with `ρ`
  have hρmeet := allMeet_same hB hρf.1 hBρ (by rw [hρc, hBj])
  have hlowV : ∀ x y, x < a → y < a → (PR V x y ↔ PR ρ.1 x y) := by
    intro x y hx hy
    constructor
    · intro h
      obtain ⟨a₁, ha₁, hxa⟩ := hρmeet x ((hρdom x).mpr hx)
      obtain ⟨b₁, hb₁, hyb⟩ := hρmeet y ((hρdom y).mpr hy)
      have hρV : ∀ u w, u < a → w < a → PR ρ.1 u w → PR V u w := fun u w hu hw h' =>
        hVU' u w (by omega) (by omega) (((prec_fin_fin hρf hUf).mp hρU).2 u w (by omega)
          (by omega) |>.mp h')
      have hab : PR V a₁ b₁ := ((hρV _ _ hx (by omega) hxa).symm.trans hV.1 h).trans hV.1
        (hρV _ _ hy (by omega) hyb)
      have hab' : PR B a₁ b₁ := ((prec_fin hB hV.1).mp hBV).2 a₁ b₁ ha₁ hb₁ |>.mpr hab
      have hab'' : PR ρ.1 a₁ b₁ := ((prec_fin hB hρf.1).mp hBρ).2 a₁ b₁ ha₁ hb₁ |>.mp hab'
      exact (hxa.trans hρf.1 hab'').trans hρf.1 hyb.symm
    · intro h
      exact hVU' x y (by omega) (by omega) (((prec_fin_fin hρf hUf).mp hρU).2 x y (by omega)
        (by omega) |>.mp h)
  have hlowV' : ∀ x y, x < a → y < a → (PR V' x y ↔ PR ρ.1 x y) := by
    intro x y hx hy
    rw [← hcol, restr_PR hV'.1 (hVcd (L c))]
    exact ⟨fun h => ⟨hx, hy, h⟩, fun h => h.2.2⟩
  have hVV' : V = V' := by
    apply eq_of_PR hV.1 hV'.1
    intro x y
    constructor
    · intro h
      have hx := (hVdom x).mp h.left
      have hy := (hVdom y).mp h.right
      obtain ⟨t, ht, hxt, hxt'⟩ := hrep x hx
      obtain ⟨u, hu, hyu, hyu'⟩ := hrep y hy
      have htu : PR V t u := (hxt.symm.trans hV.1 h).trans hV.1 hyu
      have htu' : PR V' t u := (hlowV' t u ht hu).mpr ((hlowV t u ht hu).mp htu)
      exact (hxt'.trans hV'.1 htu').trans hV'.1 hyu'.symm
    · intro h
      have hx := (hV'dom x).mp h.left
      have hy := (hV'dom y).mp h.right
      obtain ⟨t, ht, hxt, hxt'⟩ := hrep x hx
      obtain ⟨u, hu, hyu, hyu'⟩ := hrep y hy
      have htu' : PR V' t u := (hxt'.symm.trans hV'.1 h).trans hV'.1 hyu'
      have htu : PR V t u := (hlowV t u ht hu).mpr ((hlowV' t u ht hu).mp htu')
      exact (hxt.trans hV.1 htu).trans hV.1 hyu.symm
  rw [hVV']
  exact hV'E

/-! ### Claim 3 -/

/-- The `m`-block partitions all of whose `j`-block coarsenings extending `B` lie in `E`. -/
private def Full (B : Set (Set ℕ)) (E : Set (Set (Set ℕ))) (j : ℕ) : Set (Set (Set ℕ)) :=
  {T | ∀ V ∈ finiteBlockSet B T j, V ∈ E}

/-- Claim 2*: inside `(B, W)^ω`, every partition in `C` has a `(j+1)`-block partition fitting it whose
`j`-block coarsenings extending `B` all lie in `E`. -/
private lemma claim2star {C : Set (Set (Set ℕ))} (hC : IsRamseyPartitionFamily C)
    {B W : Set (Set ℕ)} (hB : B ∈ omegaFinPartitions) (hBpos : 0 < fd B) {j : ℕ}
    (hBj : B.encard = j) (hW : W ∈ C) (E : Set (Set (Set ℕ))) (hE : IsCDense C B W j E) :
    ∀ X ∈ dualEllentuckNbhd B W ∩ C, ∃ U ∈ dualEllentuckStarNbhd B X (j + 1), U ∈ Full B E j := by
  rintro X ⟨⟨hXi, hBX, hXW⟩, hXC⟩
  have hE' := dense_mono hE hXi (inf_part (memC_inf hC hW)) hXW
  obtain ⟨Z₀, ⟨⟨hZi, hBZ, hZX⟩, hZC⟩, St, hSt, P1⟩ := claim1 hC hB hBpos hXC hBX j E hE'
  obtain ⟨k, hk⟩ := Set.mem_iUnion.mp hSt
  obtain ⟨⟨hStf, -⟩, hBSt, hStZ⟩ := hk
  obtain ⟨⟨hZ'i, hStZ', hZ'Z⟩, -⟩ := meet_nbhd hC (star_fin hStf).1 hZC hStZ
  have P1' : ∀ S ∈ dualEllentuckStarNbhdLt St (meetP (partitionStar St) Z₀),
      (finiteBlockSet B S j ∩ E).Nonempty := by
    intro S hS
    obtain ⟨k', hk'⟩ := Set.mem_iUnion.mp hS
    exact P1 S (Set.mem_iUnion.mpr ⟨k', star_sub hk' hZ'i (inf_part hZi) hZ'Z⟩)
  obtain ⟨U, hU, hUE⟩ := claim2 E hB hBj hStf hBSt hZ'i hStZ' P1'
  exact ⟨U, star_sub (star_sub hU hZ'i (inf_part hZi) hZ'Z) hZi (inf_part hXi) hZX, hUE⟩

/-- A task of the stage `M`: a `(j+1)`-block coarsening of `M^*` extending `B`. -/
private def Tasks (B M : Set (Set ℕ)) (j : ℕ) : Set (Set (Set ℕ)) :=
  {T | T ∈ omegaFinPartitions ∧ fd T = fd M + 1 ∧ PrecEqPartition B T ∧ T.encard = (j + 1 : ℕ) ∧
    IsCoarserThan T (partitionStar M)}

private lemma tasks_finite (B M : Set (Set ℕ)) (j : ℕ) : (Tasks B M j).Finite := by
  apply ((Set.finite_Iio (fd M + 1)).finite_subsets.finite_subsets).subset
  rintro T ⟨hT, hTd, -⟩ b hb
  have : b ⊆ partitionDom T := Set.subset_sUnion_of_mem hb
  rw [dom_fin hT, hTd] at this
  exact this

/-- Claim 3 of the proof, for a general base `B` and dense set `E`: some `(j+1)`-block `S` extending `B` and
some `X` have the partitions of `Full B E j` dense in `(S, X)^(j+1)*`. -/
private lemma claim3 {C : Set (Set (Set ℕ))} (hC : IsRamseyPartitionFamily C)
    {B W : Set (Set ℕ)} (hB : B ∈ omegaFinPartitions) (hBpos : 0 < fd B) {j : ℕ}
    (hBj : B.encard = j) (hW : W ∈ C) (hBW : PrecEqPartition B W) (E : Set (Set (Set ℕ)))
    (hE : IsCDense C B W j E) :
    ∃ S, S ∈ omegaFinPartitions ∧ PrecEqPartition B S ∧ S.encard = (j + 1 : ℕ) ∧
      ∃ X ∈ dualEllentuckNbhd S W ∩ C, IsCDense C S X (j + 1) (Full B E j) := by
  by_contra H
  simp only [not_exists, not_and] at H
  have hWi := memC_inf hC hW
  -- killing one task
  have kill : ∀ M X, M ∈ omegaFinPartitions → PrecEqPartition B M →
      PrecEqPartition (partitionStar M) X → X ∈ dualEllentuckNbhd B W ∩ C → ∀ T ∈ Tasks B M j,
      ∃ X' ∈ dualEllentuckNbhd (partitionStar M) X ∩ C,
        dualEllentuckStarNbhd T X' (j + 1) ∩ Full B E j = ∅ := by
    rintro M X hM hBM hMX ⟨⟨hXi, hBX, hXW⟩, hXC⟩ T ⟨hT, hTd, hBT, hTc, hTM⟩
    have hMs := star_fin hM
    have hTX : IsCoarserThan T X := coarser_trans hT.1 (star_isPartition hM) (inf_part hXi)
      (by rw [dom_fin hT, star_dom hM, hTd]) hTM
      (coarser_of_prec (star_isPartition hM) (inf_part hXi) hMX)
    obtain ⟨⟨hQi, hTQ, hQX⟩, hQC⟩ := meet_nbhd hC hT hXC hTX
    have hQW : IsCoarserThan (meetP T X) W := coarser_trans (inf_part hQi) (inf_part hXi)
      (inf_part hWi) (by rw [inf_dom hQi, inf_dom hXi]) hQX hXW
    have hnd := H T hT hBT hTc (meetP T X) ⟨⟨hQi, hTQ, hQW⟩, hQC⟩
    simp only [IsCDense, not_forall, Set.not_nonempty_iff_eq_empty] at hnd
    obtain ⟨Z, ⟨⟨hZi, hTZ, hZQ⟩, hZC⟩, hZE⟩ := hnd
    have hZX' : IsCoarserThan Z X := coarser_trans (inf_part hZi) (inf_part hQi) (inf_part hXi)
      (by rw [inf_dom hZi, inf_dom hQi]) hZQ hQX
    have hZX : ∀ x y, PR X x y → PR Z x y := (coarser_inf hZi (inf_part hXi)).mp hZX'
    have hSX := (prec_fin_inf hMs.1 hXi).mp hMX
    have hTZ' := (prec_fin_inf hT hZi).mp hTZ
    have hTM' := (coarser_fin hT (star_isPartition hM)).mp hTM
    have hSZ : ∀ x y, x < fd (partitionStar M) → y < fd (partitionStar M) →
        PR (partitionStar M) x y → PR Z x y := by
      intro x y hx hy h
      rw [hMs.2] at hx hy
      exact (hTZ' x y (by omega) (by omega)).mp (hTM' x y (by omega) (by omega) h)
    have hR := refine_inf hMs.1 hXi hZi hZX
    refine ⟨refineP (partitionStar M) X Z, ⟨⟨hR, refine_prec hMs.1 hXi hZi hZX hSX hSZ,
      refine_coarser hMs.1 hXi hZi hZX⟩, hC.1.2.1.2 Z hZC _ hR (refine_finer hMs.1 hXi hZi hZX)⟩, ?_⟩
    apply Set.eq_empty_of_subset_empty
    rintro U ⟨⟨⟨hU, hUc⟩, hTU, hUR⟩, hUF⟩
    have hTUd := (prec_fin_fin hT hU).mp hTU
    have hfit := refine_fit hMs.1 hXi hZi hZX hU (by rw [hMs.2, ← hTd]; exact hTUd.1)
      (fun x y hx hy h => by
        rw [hMs.2, ← hTd] at hx hy
        exact (hTUd.2 x y hx hy).mp ((hTZ' x y hx hy).mpr h)) hUR
    have : U ∈ dualEllentuckStarNbhd T Z (j + 1) ∩ Full B E j := ⟨⟨⟨hU, hUc⟩, hTU, hfit⟩, hUF⟩
    rw [hZE] at this
    exact this
  -- killing all tasks of a stage
  have killAll : ∀ M X, M ∈ omegaFinPartitions → PrecEqPartition B M →
      PrecEqPartition (partitionStar M) X → X ∈ dualEllentuckNbhd B W ∩ C →
      ∃ X' ∈ dualEllentuckNbhd (partitionStar M) X ∩ C, ∀ T ∈ Tasks B M j,
        dualEllentuckStarNbhd T X' (j + 1) ∩ Full B E j = ∅ := by
    intro M X hM hBM hMX hX
    have hXi := hX.1.1
    have hMs := star_fin hM
    suffices h : ∀ F : Finset (Set (Set ℕ)), ↑F ⊆ Tasks B M j →
        ∃ X' ∈ dualEllentuckNbhd (partitionStar M) X ∩ C, ∀ T ∈ F,
          dualEllentuckStarNbhd T X' (j + 1) ∩ Full B E j = ∅ by
      obtain ⟨X', hX', hall⟩ := h (tasks_finite B M j).toFinset (by simp)
      exact ⟨X', hX', fun T hT => hall T (by simpa using hT)⟩
    intro F
    induction F using Finset.induction_on with
    | empty =>
      intro _
      exact ⟨X, ⟨⟨hXi, hMX, coarser_refl (inf_part hXi)⟩, hX.2⟩, fun T hT => absurd hT (by simp)⟩
    | insert T F hTF ih =>
      intro hsub
      obtain ⟨X', ⟨⟨hX'i, hMX', hX'X⟩, hX'C⟩, hall⟩ := ih (fun x hx => hsub (by simp [hx]))
      have hX'W : IsCoarserThan X' W := coarser_trans (inf_part hX'i) (inf_part hXi) (inf_part hWi)
        (by rw [inf_dom hX'i, inf_dom hXi]) hX'X hX.1.2.2
      have hBX' : PrecEqPartition B X' := prec_trans (fin_part hB) (star_isPartition hM)
        (inf_part hX'i) (prec_trans (fin_part hB) (fin_part hM) (star_isPartition hM) hBM
          (prec_star_self hM)) hMX'
      obtain ⟨X'', ⟨⟨hX''i, hMX'', hX''X'⟩, hX''C⟩, hkill⟩ :=
        kill M X' hM hBM hMX' ⟨⟨hX'i, hBX', hX'W⟩, hX'C⟩ T (hsub (by simp))
      refine ⟨X'', ⟨⟨hX''i, hMX'', coarser_trans (inf_part hX''i) (inf_part hX'i) (inf_part hXi)
        (by rw [inf_dom hX''i, inf_dom hX'i]) hX''X' hX'X⟩, hX''C⟩, fun T' hT' => ?_⟩
      rcases Finset.mem_insert.mp hT' with rfl | hT'
      · exact hkill
      · apply Set.eq_empty_of_subset_empty
        rw [← hall T' hT']
        exact Set.inter_subset_inter_left _ fun U hU => star_sub hU hX''i (inf_part hX'i) hX''X'
  let Inv : Set (Set ℕ) → Set (Set ℕ) → Prop := fun M X =>
    M ∈ omegaFinPartitions ∧ PrecEqPartition B M ∧ PrecEqPartition (partitionStar M) X ∧
      X ∈ dualEllentuckNbhd B W
  let Rel : Set (Set ℕ) → Set (Set ℕ) → Set (Set ℕ) → Set (Set ℕ) → Prop := fun M _ _ X' =>
    ∀ T ∈ Tasks B M j, dualEllentuckStarNbhd T X' (j + 1) ∩ Full B E j = ∅
  -- the first move
  obtain ⟨T₀, hT₀, -, hBT₀, hT₀W, -, hT₀m⟩ := ext_exists hWi hB hBW
  have hI0 : Inv T₀ W := ⟨hT₀, hBT₀, hT₀W, hWi, hBW, coarser_refl (inf_part hWi)⟩
  have h0 : T₀ ∈ omegaFinPartitions ∧ W ∈ C ∧ IsDualEllentuckPair (partitionStar T₀) W :=
    ⟨hT₀, hW, (star_fin hT₀).1, hWi, coarser_of_prec (star_isPartition hT₀) (inf_part hWi) hT₀W⟩
  have step : ∀ S X Y, Inv S X → Y ∈ dualEllentuckNbhd (partitionStar S) X ∩ C →
      ∃ S' X', LegalNext C S Y S' X' ∧ Inv S' X' ∧ Rel S X S' X' := by
    rintro M X Y ⟨hM, hBM, hMX, hXi, hBX, hXW⟩ ⟨⟨hYi, hMY, hYX⟩, hYC⟩
    have hYW : IsCoarserThan Y W := coarser_trans (inf_part hYi) (inf_part hXi) (inf_part hWi)
      (by rw [inf_dom hYi, inf_dom hXi]) hYX hXW
    have hBMs : PrecEqPartition B (partitionStar M) :=
      prec_trans (fin_part hB) (fin_part hM) (star_isPartition hM) hBM (prec_star_self hM)
    have hBY : PrecEqPartition B Y := prec_trans (fin_part hB) (star_isPartition hM) (inf_part hYi)
      hBMs hMY
    obtain ⟨X', ⟨⟨hX'i, hMX', hX'Y⟩, hX'C⟩, hkill⟩ :=
      killAll M Y hM hBM hMY ⟨⟨hYi, hBY, hYW⟩, hYC⟩
    obtain ⟨M', hM', -, hMM', hM'X', hM'c, -⟩ := ext_exists hX'i (star_fin hM).1 hMX'
    have hBM' : PrecEqPartition B M' := prec_trans (fin_part hB) (star_isPartition hM) (fin_part hM')
      hBMs hMM'
    have hM'Y : IsCoarserThan (partitionStar M') Y := fit_sub hM' hX'i (inf_part hYi)
      (coarser_of_prec (star_isPartition hM') (inf_part hX'i) hM'X') hX'Y
    refine ⟨M', X', ⟨hM', hMM', by rw [hM'c, encard_partitionStar hM], hM'Y,
      ⟨hX'i, hM'X', hX'Y⟩, hX'C⟩, ⟨hM', hBM', hM'X', hX'i, ?_, ?_⟩, hkill⟩
    · exact prec_trans (fin_part hB) (star_isPartition hM') (inf_part hX'i)
        (prec_trans (fin_part hB) (fin_part hM') (star_isPartition hM') hBM' (prec_star_self hM'))
        hM'X'
    · exact coarser_trans (inf_part hX'i) (inf_part hYi) (inf_part hWi)
        (by rw [inf_dom hX'i, inf_dom hYi]) hX'Y hYW
  obtain ⟨M, Xs, Z, hM0, -, hInv, hleg, hRel, hZC, hZ⟩ := game_lemma hC Inv Rel h0 hI0 step
  have hZi := memC_inf hC hZC
  have hMZ : ∀ i, PrecEqPartition (M i) Z := fun i => (hZ i).2.1
  have hBZ : PrecEqPartition B Z :=
    prec_trans (fin_part hB) (fin_part (hInv 0).1) (inf_part hZi) (hInv 0).2.1 (hMZ 0)
  have hZW : IsCoarserThan Z W := coarser_trans (inf_part hZi) (inf_part (hInv 0).2.2.2.1)
    (inf_part hWi) (by rw [inf_dom hZi, inf_dom (hInv 0).2.2.2.1]) (hZ 0).2.2 (hInv 0).2.2.2.2.2
  -- a `(j+1)`-block partition fitting the limit with all coarsenings in `E`
  obtain ⟨U, ⟨⟨hU, hUc⟩, hBU, hUZ⟩, hUF⟩ := claim2star hC hB hBpos hBj hW E hE Z ⟨⟨hZi, hBZ, hZW⟩, hZC⟩
  have hUZ' := (coarser_star hU (inf_part hZi)).mp hUZ
  obtain ⟨v, hvU, hvB, hvrest⟩ := var_of_card_succ (fin_part hB) hU.1 hBU (finite_of_fin hB)
    (by rw [hUc, hBj]; push_cast; rfl)
  set v₀ := bmin U v with hv₀
  have hvv₀ : PR U v v₀ := bmin_PR hvU
  have hv₀U : v₀ < fd U := (mem_dom_fin hU).mp hvv₀.right
  have hv₀B : ∀ a ∈ partitionDom B, ¬ PR U v₀ a := fun a ha h => hvB a ha (hvv₀.trans hU.1 h)
  have hBv₀ : fd B ≤ v₀ := by
    by_contra hlt
    exact hv₀B v₀ ((mem_dom_fin hB).mpr (by omega)) (PR.refl hvv₀.right)
  have hbm : IsBM Z v₀ := by
    intro y hy hyv
    have hUy : PR U y v₀ := (star_PR' (by omega)).mp (hUZ' |> fun h => by
      exact (star_PR' (by omega)).mpr (h.1 y v₀ (by omega) hv₀U hyv))
    exact absurd (bmin_le_of (hvv₀.trans hU.1 hUy.symm)) (by omega)
  have hge : fd (M 0) ≤ v₀ := by
    by_contra hlt
    push Not at hlt
    rw [hM0] at hlt
    obtain ⟨a, ha, hva⟩ := hT₀m v₀ ((mem_dom_fin hT₀).mpr hlt)
    have := ((prec_fin_inf hT₀ hZi).mp (hM0 ▸ hMZ 0) _ _ hlt
      ((mem_dom_fin hT₀).mp hva.right)).mp hva
    exact hbm a (by simp only [Set.mem_Iio] at ha; omega) this.symm
  have hstep : ∀ i, PrecEqPartition (partitionStar (M i)) (M (i + 1)) ∧
      (M (i + 1)).encard = (M i).encard + 1 := by
    intro i
    obtain ⟨Y, -, hl⟩ := hleg i
    exact ⟨hl.2.1, hl.2.2.1⟩
  obtain ⟨i, hi⟩ := stage_lemma (fun i => (hInv i).1) hstep hMZ hZi hge hbm
  -- the trace of `U` on `v₀ + 1` is a task of the stage `M i`
  have hle : Iio (v₀ + 1) ⊆ partitionDom U := by
    intro z hz
    rw [mem_dom_fin hU]
    simp only [Set.mem_Iio] at hz
    omega
  obtain ⟨hT, hTd⟩ := restr_fin hU.1 hle
  have hTPR : ∀ x y, PR (restr U (v₀ + 1)) x y ↔ x < v₀ + 1 ∧ y < v₀ + 1 ∧ PR U x y :=
    fun x y => restr_PR hU.1 hle
  have hTU : PrecEqPartition (restr U (v₀ + 1)) U := by
    rw [prec_fin_fin hT hU, hTd]
    exact ⟨by omega, fun x y hx hy => by rw [hTPR]; exact ⟨fun h => h.2.2, fun h => ⟨hx, hy, h⟩⟩⟩
  have hBUd := (prec_fin_fin hB hU).mp hBU
  have hBT : PrecEqPartition B (restr U (v₀ + 1)) := by
    rw [prec_fin_fin hB hT, hTd]
    refine ⟨by omega, fun x y hx hy => ?_⟩
    rw [hBUd.2 x y hx hy, hTPR]
    exact ⟨fun h => ⟨by omega, by omega, h⟩, fun h => h.2.2⟩
  have hTc : (restr U (v₀ + 1)).encard = (j + 1 : ℕ) := by
    rw [card_succ (fin_part hB) hT.1 hBT (v := v₀) ((mem_dom_fin hT).mpr (by omega)) ?_ ?_, hBj]
    · push_cast; rfl
    · intro a ha h
      exact hv₀B a ha ((hTPR _ _).mp h).2.2
    · intro x hx hxB
      rw [mem_dom_fin hT, hTd] at hx
      refine (hTPR _ _).mpr ⟨hx, by omega, ?_⟩
      have hxB' : ∀ a ∈ partitionDom B, ¬ PR U x a := by
        intro a ha h
        have ha' := (mem_dom_fin hB).mp ha
        exact hxB a ha ((hTPR _ _).mpr ⟨hx, by omega, h⟩)
      exact (hvrest x ((mem_dom_fin hU).mpr (by omega)) hxB').trans hU.1 hvv₀
  have hTtask : restr U (v₀ + 1) ∈ Tasks B (M i) j := by
    refine ⟨hT, by rw [hTd, hi], hBT, hTc, ?_⟩
    rw [coarser_fin hT (star_isPartition (hInv i).1), hTd]
    intro x y hx hy hxy
    refine (hTPR x y).mpr ⟨hx, hy, ?_⟩
    rcases star_PR.mp hxy with h | ⟨rfl, rfl⟩
    · have hx' := (mem_dom_fin (hInv i).1).mp h.left
      have hy' := (mem_dom_fin (hInv i).1).mp h.right
      have hZxy := ((prec_fin_inf (hInv i).1 hZi).mp (hMZ i) x y hx' hy').mp h
      exact hUZ'.1 x y (by omega) (by omega) hZxy
    · exact PR.refl ((mem_dom_fin hU).mpr (by omega))
  have hmem : U ∈ dualEllentuckStarNbhd (restr U (v₀ + 1)) (Xs (i + 1)) (j + 1) ∩ Full B E j :=
    ⟨⟨⟨hU, hUc⟩, hTU, fit_sub hU hZi (inf_part (hInv (i + 1)).2.2.2.1) hUZ (hZ (i + 1)).2.2⟩, hUF⟩
  rw [hRel i _ hTtask] at hmem
  exact hmem

/-! ### Claim 4 -/

/-- A `(|B'|+1)`-block partition `S` extending `B'` extends `U^*`, where `U` is `S` cut just before the least
number of its new block. -/
private lemma split_var {B' S : Set (Set ℕ)} (hB' : B' ∈ omegaFinPartitions) (hS : S ∈ omegaFinPartitions)
    (hBS : PrecEqPartition B' S) (hc : S.encard = B'.encard + 1) :
    ∃ U, U ∈ omegaFinPartitions ∧ PrecEqPartition B' U ∧ U.encard = B'.encard ∧
      PrecEqPartition (partitionStar U) S ∧ AllMeet S (Iio (fd U + 1)) ∧
      AllMeet U (Iio (fd B')) := by
  obtain ⟨v, hvS, hvB, hvrest⟩ := var_of_card_succ (fin_part hB') hS.1 hBS (finite_of_fin hB') hc
  set v₀ := bmin S v
  have hvv₀ : PR S v v₀ := bmin_PR hvS
  have hv₀S : v₀ < fd S := (mem_dom_fin hS).mp hvv₀.right
  have hv₀B : ∀ a ∈ partitionDom B', ¬ PR S v₀ a := fun a ha h => hvB a ha (hvv₀.trans hS.1 h)
  have hBv₀ : fd B' ≤ v₀ := by
    by_contra hlt
    exact hv₀B v₀ ((mem_dom_fin hB').mpr (by omega)) (PR.refl hvv₀.right)
  have hle : Iio v₀ ⊆ partitionDom S := by
    intro z hz
    rw [mem_dom_fin hS]
    simp only [Set.mem_Iio] at hz
    omega
  obtain ⟨hU, hUd⟩ := restr_fin hS.1 hle
  have hUPR : ∀ x y, PR (restr S v₀) x y ↔ x < v₀ ∧ y < v₀ ∧ PR S x y := fun x y => restr_PR hS.1 hle
  have hBSd := (prec_fin_fin hB' hS).mp hBS
  have hBU : PrecEqPartition B' (restr S v₀) := by
    rw [prec_fin_fin hB' hU, hUd]
    refine ⟨hBv₀, fun x y hx hy => ?_⟩
    rw [hBSd.2 x y hx hy, hUPR]
    exact ⟨fun h => ⟨by omega, by omega, h⟩, fun h => h.2.2⟩
  have hsmall : ∀ x, x < v₀ → ∃ a < fd B', PR S x a := by
    intro x hx
    by_contra hno
    push Not at hno
    have hxv : PR S x v := hvrest x ((mem_dom_fin hS).mpr (by omega))
      (fun a ha => hno a ((mem_dom_fin hB').mp ha))
    have := bmin_le_of hxv.symm
    omega
  have hUm : AllMeet (restr S v₀) (Iio (fd B')) := by
    intro x hx
    rw [mem_dom_fin hU, hUd] at hx
    obtain ⟨a, ha, hxa⟩ := hsmall x hx
    exact ⟨a, ha, (hUPR x a).mpr ⟨hx, by omega, hxa⟩⟩
  refine ⟨restr S v₀, hU, hBU, ?_, ?_, ?_, hUm⟩
  · apply card_of_allMeet (fin_part hB') hU.1 hBU
    rw [dom_fin hB']
    exact hUm
  · rw [prec_star hU hS.1, hUd]
    refine ⟨fun z hz => (mem_dom_fin hS).mpr (by simp only [Set.mem_Iio] at hz; omega),
      fun x y hx hy => by rw [hUPR]; exact ⟨fun h => h.2.2, fun h => ⟨hx, hy, h⟩⟩, ?_⟩
    intro y hy hyv
    have := bmin_le_of (hvv₀.trans hS.1 hyv.symm)
    omega
  · intro x hx
    rw [hUd]
    by_cases h : ∃ a ∈ partitionDom B', PR S x a
    · obtain ⟨a, ha, hxa⟩ := h
      exact ⟨a, by have := (mem_dom_fin hB').mp ha; simp only [Set.mem_Iio]; omega, hxa⟩
    · push Not at h
      exact ⟨v₀, by simp, (hvrest x hx h).trans hS.1 hvv₀⟩

/-- If `U^* ≼ S`, every block of `S` meets `Dom(U^*)` and `S ≼ X`, then `(U^*, X)^ω = (S, X)^ω`; so density in
`(S, X)` gives density in `(U^*, X)`. -/
private lemma dense_split {C : Set (Set (Set ℕ))} {U S X : Set (Set ℕ)} {k : ℕ}
    {F : Set (Set (Set ℕ))} (hU : U ∈ omegaFinPartitions) (hS : S ∈ omegaFinPartitions)
    (hUS : PrecEqPartition (partitionStar U) S) (hm : AllMeet S (Iio (fd U + 1)))
    (hX : X ∈ omegaInfPartitions) (hSX : PrecEqPartition S X) (h : IsCDense C S X k F) :
    IsCDense C (partitionStar U) X k F := by
  rintro Y ⟨⟨hYi, hUY, hYX⟩, hYC⟩
  have hUs := star_fin hU
  have hSY : PrecEqPartition S Y := by
    rw [prec_fin_inf hS hYi]
    have hSX' := (prec_fin_inf hS hX).mp hSX
    have hYX' := (coarser_inf hYi (inf_part hX)).mp hYX
    have hUY' := (prec_fin_inf hUs.1 hYi).mp hUY
    have hUS' := (prec_fin_fin hUs.1 hS).mp hUS
    rw [hUs.2] at hUY' hUS'
    intro x y hx hy
    constructor
    · intro h
      exact hYX' x y ((hSX' x y hx hy).mp h)
    · intro h
      obtain ⟨a, ha, hxa⟩ := hm x ((mem_dom_fin hS).mpr hx)
      obtain ⟨b, hb, hyb⟩ := hm y ((mem_dom_fin hS).mpr hy)
      simp only [Set.mem_Iio] at ha hb
      have ha' := (mem_dom_fin hS).mp hxa.right
      have hb' := (mem_dom_fin hS).mp hyb.right
      have hYab : PR Y a b := ((hYX' x a ((hSX' x a hx ha').mp hxa)).symm.trans (inf_part hYi) h).trans
        (inf_part hYi) (hYX' y b ((hSX' y b hy hb').mp hyb))
      have hSab : PR S a b := (hUS'.2 a b ha hb).mp ((hUY' a b ha hb).mpr hYab)
      exact (hxa.trans hS.1 hSab).trans hS.1 hyb.symm
  obtain ⟨T, ⟨hTk, hST, hTY⟩, hTF⟩ := h Y ⟨⟨hYi, hSY, hYX⟩, hYC⟩
  exact ⟨T, ⟨hTk, prec_trans (star_isPartition hU) hS.1 hTk.1.1 hUS hST, hTY⟩, hTF⟩

/-- A `(|B'|+1)`-block partition extending `B'` all of whose `|B'|`-block coarsenings extending `B'` lie in
`Full B E j` lies itself in `Full B E j`. -/
private lemma full_step {B B' T : Set (Set ℕ)} {E : Set (Set (Set ℕ))} {j j' : ℕ}
    (hB : B ∈ omegaFinPartitions) (hBj : B.encard = j) (hB' : B' ∈ omegaFinPartitions)
    (hBB' : PrecEqPartition B B') (hB'j : B'.encard = j') (hT : T ∈ omegaFinPartitions)
    (hB'T : PrecEqPartition B' T) (hTc : T.encard = B'.encard + 1)
    (hfull : T ∈ Full B' (Full B E j) j') : T ∈ Full B E j := by
  classical
  rintro V ⟨hV, hVd, hBV, hVT, hVc⟩
  obtain ⟨v, hvT, hvB, hvrest⟩ := var_of_card_succ (fin_part hB') hT.1 hB'T (finite_of_fin hB') hTc
  have hfdV : fd V = fd T := by simp only [fd, hVd]
  have hVm := allMeet_same hB hV.1 hBV (by rw [hVc, hBj])
  have hvV : v ∈ partitionDom V := by rw [hVd]; exact hvT
  obtain ⟨b, hb, hvb⟩ := hVm v hvV
  have hBB'd := (prec_fin_fin hB hB').mp hBB'
  have hbB' : b < fd B' := by omega
  have hbT : b < fd T := lt_of_lt_of_le hbB' ((prec_fin_fin hB' hT).mp hB'T).1
  have hVT' := (coarser_fin hV (fin_part hT)).mp hVT
  rw [hfdV] at hVT'
  -- merge the new block of `T` into the block of `b`
  let g : ℕ → ℕ := fun x => if PR T x v then b else x
  let r : ℕ → ℕ → Prop := fun x y => PR T (g x) (g y)
  have hg : ∀ x, x < fd T → g x < fd T := by
    intro x hx
    simp only [g]
    split_ifs <;> omega
  have hr : EqvOn (Iio (fd T)) r :=
    ⟨fun x hx => PR.refl ((mem_dom_fin hT).mpr (hg x hx)), fun _ _ _ _ h => h.symm,
      fun _ _ _ _ _ _ h1 h2 => h1.trans hT.1 h2⟩
  obtain ⟨hW, hWd⟩ := fin_of (isPartition_ofRel hr) (dom_ofRel hr)
  have hWPR : ∀ x y, PR (ofRel (Iio (fd T)) r) x y ↔ x < fd T ∧ y < fd T ∧ PR T (g x) (g y) :=
    fun x y => PR_ofRel hr
  have hnotv : ∀ a, a < fd B' → ¬ PR T a v := fun a ha h => hvB a ((mem_dom_fin hB').mpr ha) h.symm
  have hga : ∀ a, a < fd B' → g a = a := fun a ha => by simp only [g, hnotv a ha, ↓reduceIte]
  have hB'Td := (prec_fin_fin hB' hT).mp hB'T
  have hB'W : PrecEqPartition B' (ofRel (Iio (fd T)) r) := by
    rw [prec_fin_fin hB' hW, hWd]
    refine ⟨hB'Td.1, fun x y hx hy => ?_⟩
    rw [hWPR, hga x hx, hga y hy, hB'Td.2 x y hx hy]
    exact ⟨fun h => ⟨by omega, by omega, h⟩, fun h => h.2.2⟩
  have hWm : AllMeet (ofRel (Iio (fd T)) r) (Iio (fd B')) := by
    intro x hx
    rw [mem_dom_fin hW, hWd] at hx
    by_cases hxv : PR T x v
    · refine ⟨b, hbB', (hWPR x b).mpr ⟨hx, hbT, ?_⟩⟩
      simp only [g, hxv, hnotv b hbB', ↓reduceIte]
      exact PR.refl ((mem_dom_fin hT).mpr hbT)
    · have : ∃ a ∈ partitionDom B', PR T x a := by
        by_contra hno
        push Not at hno
        exact hxv (hvrest x ((mem_dom_fin hT).mpr hx) hno)
      obtain ⟨a, ha, hxa⟩ := this
      have ha' := (mem_dom_fin hB').mp ha
      refine ⟨a, ha', (hWPR x a).mpr ⟨hx, by omega, ?_⟩⟩
      simp only [g, hxv, hnotv a ha', ↓reduceIte]
      exact hxa
  have hWmem : ofRel (Iio (fd T)) r ∈ finiteBlockSet B' T j' := by
    refine ⟨hW, by rw [dom_ofRel hr, dom_fin hT], hB'W, ?_, ?_⟩
    · rw [coarser_fin hW hT.1, hWd]
      intro x y hx hy hxy
      refine (hWPR x y).mpr ⟨hx, hy, ?_⟩
      by_cases hxv : PR T x v
      · have hyv : PR T y v := hxy.symm.trans hT.1 hxv
        simp only [g, hxv, hyv, ↓reduceIte]
        exact PR.refl ((mem_dom_fin hT).mpr hbT)
      · have hyv : ¬ PR T y v := fun h => hxv (hxy.trans hT.1 h)
        simp only [g, hxv, hyv, ↓reduceIte]
        exact hxy
    · rw [card_of_allMeet (fin_part hB') hW.1 hB'W (by rw [dom_fin hB']; exact hWm), hB'j]
  apply hfull _ hWmem
  refine ⟨hV, by rw [hVd, dom_fin hT, dom_ofRel hr], hBV, ?_, hVc⟩
  rw [coarser_fin hV hW.1, hfdV]
  intro x y hx hy hxy
  have hxy' := ((hWPR x y).mp hxy).2.2
  have hgx : ∀ z, z < fd T → PR V z (g z) := by
    intro z hz
    by_cases hzv : PR T z v
    · simp only [g, hzv, ↓reduceIte]
      exact (hVT' z v hz ((mem_dom_fin hT).mp hvT) hzv).trans hV.1 hvb
    · simp only [g, hzv, ↓reduceIte]
      exact PR.refl ((mem_dom_fin hV).mpr (by omega))
  exact ((hgx x hx).trans hV.1 (hVT' _ _ (hg x hx) (hg y hy) hxy')).trans hV.1 (hgx y hy).symm

/-- If `B ≼ U` with as many blocks, then the only coarsening of `U` with the same domain extending `B` is `U`
itself. -/
private lemma coarsening_eq {B U V : Set (Set ℕ)} {j : ℕ} (hB : B ∈ omegaFinPartitions)
    (hU : U ∈ omegaFinPartitions) (hBU : PrecEqPartition B U) (hUc : U.encard = B.encard)
    (hV : V ∈ finiteBlockSet B U j) : V = U := by
  obtain ⟨hVf, hVd, hBV, hVU, -⟩ := hV
  have hfd : fd V = fd U := by simp only [fd, hVd]
  have hVU' := (coarser_fin hVf (fin_part hU)).mp hVU
  rw [hfd] at hVU'
  have hm := allMeet_same hB hU.1 hBU hUc
  have hBV' := (prec_fin hB hVf.1).mp hBV
  have hBU' := (prec_fin hB hU.1).mp hBU
  apply eq_of_PR hVf.1 hU.1
  intro x y
  constructor
  · intro h
    have hx := (mem_dom_fin hVf).mp h.left
    have hy := (mem_dom_fin hVf).mp h.right
    rw [hfd] at hx hy
    obtain ⟨a, ha, hxa⟩ := hm x ((mem_dom_fin hU).mpr hx)
    obtain ⟨b, hb, hyb⟩ := hm y ((mem_dom_fin hU).mpr hy)
    have hBd := (prec_fin_fin hB hU).mp hBU
    have hVab : PR V a b := ((hVU' x a hx (by omega) hxa).symm.trans hVf.1 h).trans hVf.1
      (hVU' y b hy (by omega) hyb)
    have hUab : PR U a b := (hBU'.2 a b ha hb).mp ((hBV'.2 a b ha hb).mpr hVab)
    exact (hxa.trans hU.1 hUab).trans hU.1 hyb.symm
  · intro h
    exact hVU' x y ((mem_dom_fin hU).mp h.left) ((mem_dom_fin hU).mp h.right) h

/-- The coarsening transfer: density of `Full B E j` in `(M^*, X)` gives density in `(V^*, V^* ⊓ X)` for every
`j`-block coarsening `V` of `M` extending `B`. -/
private lemma dense_coarsen {C : Set (Set (Set ℕ))} (hC : IsRamseyPartitionFamily C)
    {B M X V : Set (Set ℕ)} {E : Set (Set (Set ℕ))} {j k : ℕ} (hM : M ∈ omegaFinPartitions)
    (hX : X ∈ C) (hMX : PrecEqPartition (partitionStar M) X)
    (hMk : (partitionStar M).encard = k) (hd : IsCDense C (partitionStar M) X k (Full B E j))
    (hV : V ∈ finiteBlockSet B M j) :
    meetP (partitionStar V) X ∈ dualEllentuckNbhd (partitionStar V) X ∩ C ∧
      IsCDense C (partitionStar V) (meetP (partitionStar V) X) (j + 1) (Full B E j) := by
  obtain ⟨hVf, hVd, hBV, hVM, hVc⟩ := hV
  have hXi := memC_inf hC hX
  have hMs := star_fin hM
  have hVs := star_fin hVf
  have hfd : fd V = fd M := by simp only [fd, hVd]
  have hVM' := (coarser_fin hVf (fin_part hM)).mp hVM
  rw [hfd] at hVM'
  -- `V^* ⊑ M^*`
  have hVsM : ∀ x y, x < fd M + 1 → y < fd M + 1 → PR (partitionStar M) x y →
      PR (partitionStar V) x y := by
    intro x y hx hy h
    rcases star_PR.mp h with h' | ⟨rfl, rfl⟩
    · exact star_PR.mpr (Or.inl (hVM' x y ((mem_dom_fin hM).mp h'.left)
        ((mem_dom_fin hM).mp h'.right) h'))
    · exact star_PR.mpr (Or.inr ⟨hfd.symm, hfd.symm⟩)
  have hVX : IsCoarserThan (partitionStar V) X := by
    rw [coarser_fin hVs.1 (inf_part hXi), hVs.2, hfd]
    intro x y hx hy h
    exact hVsM x y hx hy (((prec_fin_inf hMs.1 hXi).mp hMX x y (by omega) (by omega)).mpr h)
  have hmeet := meet_nbhd hC hVs.1 hX hVX
  refine ⟨hmeet, ?_⟩
  obtain ⟨⟨hQi, hVQ, hQX⟩, -⟩ := hmeet
  rintro Y ⟨⟨hYi, hVY, hYQ⟩, hYC⟩
  have hYX : IsCoarserThan Y X := coarser_trans (inf_part hYi) (inf_part hQi) (inf_part hXi)
    (by rw [inf_dom hYi, inf_dom hQi]) hYQ hQX
  have hZX := (coarser_inf hYi (inf_part hXi)).mp hYX
  have hSX := (prec_fin_inf hMs.1 hXi).mp hMX
  have hVY' := (prec_fin_inf hVs.1 hYi).mp hVY
  rw [hVs.2, hfd] at hVY'
  have hSZ : ∀ x y, x < fd (partitionStar M) → y < fd (partitionStar M) →
      PR (partitionStar M) x y → PR Y x y := by
    intro x y hx hy h
    rw [hMs.2] at hx hy
    exact (hVY' x y hx hy).mp (hVsM x y hx hy h)
  have hR := refine_inf hMs.1 hXi hYi hZX
  obtain ⟨T, ⟨⟨hTf, hTc⟩, hMT, hTR⟩, hTF⟩ := hd (refineP (partitionStar M) X Y)
    ⟨⟨hR, refine_prec hMs.1 hXi hYi hZX hSX hSZ, refine_coarser hMs.1 hXi hYi hZX⟩,
      hC.1.2.1.2 Y hYC _ hR (refine_finer hMs.1 hXi hYi hZX)⟩
  have hMTd := (prec_fin_fin hMs.1 hTf).mp hMT
  rw [hMs.2] at hMTd
  have hFY : ∀ x y, x < fd (partitionStar V) → y < fd (partitionStar V) → PR T x y →
      PR (partitionStar V) x y := by
    intro x y hx hy h
    rw [hVs.2, hfd] at hx hy
    exact hVsM x y hx hy ((hMTd.2 x y hx hy).mpr h)
  have hdomT : Iio (fd (partitionStar V)) ⊆ partitionDom T := by
    intro z hz
    rw [mem_dom_fin hTf]
    rw [hVs.2, hfd] at hz
    simp only [Set.mem_Iio] at hz
    omega
  have hTp := meet_part hVs.1 hTf.1 hFY
  obtain ⟨hT', hT'd⟩ := fin_of hTp (by rw [meet_dom hVs.1 hTf.1 hFY, dom_fin hTf])
  have hVT' := meet_prec hVs.1 hTf.1 hdomT hFY
  have hT'T := meet_coarser hVs.1 hTf.1 hFY
  have hTm : AllMeet T (Iio (fd M + 1)) := by
    have := allMeet_of_card hMs.1.1 hTf.1 hMT (finite_of_fin hMs.1) (by rw [hTc, hMk])
    rw [star_dom hM] at this
    exact this
  refine ⟨meetP (partitionStar V) T, ⟨⟨hT', ?_⟩, hVT', ?_⟩, ?_⟩
  · have h1 : (meetP (partitionStar V) T).encard = (partitionStar V).encard := by
      apply card_of_allMeet hVs.1.1 hTp hVT'
      rw [star_dom hVf, hfd]
      intro x hx
      rw [meet_dom hVs.1 hTf.1 hFY] at hx
      obtain ⟨a, ha, hxa⟩ := hTm x hx
      exact ⟨a, ha, (meet_PR hVs.1 hTf.1 hFY).mpr ⟨hx, hxa.right, Or.inl hxa⟩⟩
    rw [h1, encard_partitionStar hVf, hVc]
    push_cast
    rfl
  · apply refine_fit hMs.1 hXi hYi hZX hT' (by rw [hT'd, hMs.2]; omega)
    · intro x y hx hy h
      rw [hMs.2] at hx hy
      have := (hVY' x y hx hy).mpr h
      exact ((prec_fin_fin hVs.1 hT').mp hVT').2 x y (by rw [hVs.2, hfd]; exact hx)
        (by rw [hVs.2, hfd]; exact hy) |>.mp this
    · exact fit_of_coarser hTf hT' (inf_part hR) hT'd hT'T hTR
  · intro V' hV'
    exact hTF V' (finiteBlockSet_mono hTf hT' hT'd hT'T hV')

/-! ### Claim 4 and the main construction -/

/-- A block minimum of the limit at or beyond `c` is at or beyond the first move, when every block of the first
move meets `c`. -/
private lemma stage_ge {M0 Z : Set (Set ℕ)} (hM0 : M0 ∈ omegaFinPartitions)
    (hZ : Z ∈ omegaInfPartitions) (hMZ : PrecEqPartition M0 Z) {c : ℕ} (hm : AllMeet M0 (Iio c))
    {e : ℕ} (hce : c ≤ e) (hbm : IsBM Z e) : fd M0 ≤ e := by
  by_contra hlt
  push Not at hlt
  obtain ⟨a, ha, hea⟩ := hm e ((mem_dom_fin hM0).mpr hlt)
  simp only [Set.mem_Iio] at ha
  have := ((prec_fin_inf hM0 hZ).mp hMZ e a hlt ((mem_dom_fin hM0).mp hea.right)).mp hea
  exact hbm a (by omega) this.symm

/-- A partition fitting the limit whose domain is a stage is a coarsening of that stage. -/
private lemma mem_fbs {B V M Z : Set (Set ℕ)} {j : ℕ} (hV : V ∈ omegaFinPartitions)
    (hBV : PrecEqPartition B V) (hVc : V.encard = j) (hZ : Z ∈ omegaInfPartitions)
    (hVZ : IsCoarserThan (partitionStar V) Z) (hM : M ∈ omegaFinPartitions)
    (hMZ : PrecEqPartition M Z) (hfd : fd M = fd V) : V ∈ finiteBlockSet B M j := by
  refine ⟨hV, by rw [dom_fin hV, dom_fin hM, hfd], hBV, ?_, hVc⟩
  rw [coarser_fin hV (fin_part hM)]
  intro x y hx hy hxy
  exact ((coarser_star hV (inf_part hZ)).mp hVZ).1 x y hx hy
    (((prec_fin_inf hM hZ).mp hMZ x y (by omega) (by omega)).mp hxy)

private lemma bm_of_fit {V Z : Set (Set ℕ)} (hV : V ∈ omegaFinPartitions) (hZ : IsPartition Z)
    (hVZ : IsCoarserThan (partitionStar V) Z) : IsBM Z (fd V) :=
  ((coarser_star hV hZ).mp hVZ).2

private lemma star_pos {M : Set (Set ℕ)} (hM : M ∈ omegaFinPartitions) : 0 < fd (partitionStar M) := by
  rw [(star_fin hM).2]
  omega

private lemma prec_to_star {B M : Set (Set ℕ)} (hB : B ∈ omegaFinPartitions)
    (hM : M ∈ omegaFinPartitions) (h : PrecEqPartition B M) : PrecEqPartition B (partitionStar M) :=
  prec_trans (fin_part hB) (fin_part hM) (star_isPartition hM) h (prec_star_self hM)

/-- Claim 4 of the proof (with the stars made explicit), for a general base `B` and dense set `E`: some `U` in
`E` and some `X` make `Full B E j` dense in `(U^*, X)^(j+1)*`. -/
private lemma claim4 {C : Set (Set (Set ℕ))} (hC : IsRamseyPartitionFamily C)
    {B W : Set (Set ℕ)} (hB : B ∈ omegaFinPartitions) (hBpos : 0 < fd B) {j : ℕ}
    (hBj : B.encard = j) (hW : W ∈ C) (hBW : PrecEqPartition B W) (E : Set (Set (Set ℕ)))
    (hE : IsCDense C B W j E) :
    ∃ U ∈ dualEllentuckStarNbhd B W j ∩ E, ∃ X ∈ dualEllentuckNbhd (partitionStar U) W ∩ C,
      IsCDense C (partitionStar U) X (j + 1) (Full B E j) := by
  have hWi := memC_inf hC hW
  let Inv : Set (Set ℕ) → Set (Set ℕ) → Prop := fun M X =>
    M ∈ omegaFinPartitions ∧ PrecEqPartition B M ∧ PrecEqPartition (partitionStar M) X ∧
      X ∈ C ∧ X ∈ dualEllentuckNbhd B W ∧
      ∃ k : ℕ, (partitionStar M).encard = k ∧ IsCDense C (partitionStar M) X k (Full B E j)
  obtain ⟨S, hS, hBS, hSc, X₁, ⟨⟨hX₁i, hSX₁, hX₁W⟩, hX₁C⟩, hd₁⟩ :=
    claim3 hC hB hBpos hBj hW hBW E hE
  obtain ⟨U₀, hU₀, hBU₀, hU₀c, hU₀S, hSm, hU₀m⟩ :=
    split_var hB hS hBS (by rw [hSc, hBj]; push_cast; rfl)
  have hU₀X₁ := prec_trans (star_isPartition hU₀) hS.1 (inf_part hX₁i) hU₀S hSX₁
  have hI0 : Inv U₀ X₁ := ⟨hU₀, hBU₀, hU₀X₁, hX₁C,
    ⟨hX₁i, prec_trans (fin_part hB) hS.1 (inf_part hX₁i) hBS hSX₁, hX₁W⟩, j + 1,
    by rw [encard_partitionStar hU₀, hU₀c, hBj]; push_cast; rfl,
    dense_split hU₀ hS hU₀S hSm hX₁i hSX₁ hd₁⟩
  have h0 : U₀ ∈ omegaFinPartitions ∧ X₁ ∈ C ∧ IsDualEllentuckPair (partitionStar U₀) X₁ :=
    ⟨hU₀, hX₁C, (star_fin hU₀).1, hX₁i, coarser_of_prec (star_isPartition hU₀) (inf_part hX₁i) hU₀X₁⟩
  have step : ∀ S X Y, Inv S X → Y ∈ dualEllentuckNbhd (partitionStar S) X ∩ C →
      ∃ S' X', LegalNext C S Y S' X' ∧ Inv S' X' ∧ True := by
    rintro M X Y ⟨hM, hBM, hMX, -, ⟨hXi, -, hXW⟩, k, hk, hdk⟩ ⟨⟨hYi, hMY, hYX⟩, hYC⟩
    have hMs := star_fin hM
    have hdY := dense_mono hdk hYi (inf_part hXi) hYX
    obtain ⟨S', hS', hMS', hS'c, X', ⟨⟨hX'i, hS'X', hX'Y⟩, hX'C⟩, hd'⟩ :=
      claim3 hC hMs.1 (star_pos hM) hk hYC hMY (Full B E j) hdY
    obtain ⟨U', hU', hMU', hU'c, hU'S', hS'm, -⟩ :=
      split_var hMs.1 hS' hMS' (by rw [hS'c, hk]; push_cast; rfl)
    have hU'X' := prec_trans (star_isPartition hU') hS'.1 (inf_part hX'i) hU'S' hS'X'
    have hBMs := prec_to_star hB hM hBM
    have hBU' := prec_trans (fin_part hB) hMs.1.1 hU'.1 hBMs hMU'
    have hYW : IsCoarserThan Y W := coarser_trans (inf_part hYi) (inf_part hXi) (inf_part hWi)
      (by rw [inf_dom hYi, inf_dom hXi]) hYX hXW
    have hd'' : IsCDense C S' X' (k + 1) (Full B E j) := by
      intro Y'' hY''
      obtain ⟨T, ⟨⟨hTf, hTc⟩, hS'T, hTY⟩, hTF⟩ := hd' Y'' hY''
      refine ⟨T, ⟨⟨hTf, hTc⟩, hS'T, hTY⟩, ?_⟩
      exact full_step hB hBj hMs.1 hBMs hk hTf (prec_trans hMs.1.1 hS'.1 hTf.1 hMS' hS'T)
        (by rw [hTc, hk]; push_cast; rfl) hTF
    refine ⟨U', X', ⟨hU', hMU', by rw [hU'c, encard_partitionStar hM], fit_sub hU' hX'i (inf_part hYi)
      (coarser_of_prec (star_isPartition hU') (inf_part hX'i) hU'X') hX'Y, ⟨hX'i, hU'X', hX'Y⟩, hX'C⟩,
      ⟨hU', hBU', hU'X', hX'C, ⟨hX'i, prec_trans (fin_part hB) (star_isPartition hU') (inf_part hX'i)
        (prec_to_star hB hU' hBU') hU'X', coarser_trans (inf_part hX'i) (inf_part hYi) (inf_part hWi)
        (by rw [inf_dom hX'i, inf_dom hYi]) hX'Y hYW⟩, k + 1, ?_,
        dense_split hU' hS' hU'S' hS'm hX'i hS'X' hd''⟩, trivial⟩
    rw [encard_partitionStar hU', hU'c, hk]
    push_cast
    rfl
  obtain ⟨M, Xs, Z, hM0, -, hInv, hleg, -, hZC, hZ⟩ :=
    game_lemma hC Inv (fun _ _ _ _ => True) h0 hI0 step
  have hZi := memC_inf hC hZC
  have hMZ : ∀ i, PrecEqPartition (M i) Z := fun i => (hZ i).2.1
  have hBZ : PrecEqPartition B Z :=
    prec_trans (fin_part hB) (fin_part (hInv 0).1) (inf_part hZi) (hInv 0).2.1 (hMZ 0)
  have hZW : IsCoarserThan Z W := coarser_trans (inf_part hZi) (inf_part (hInv 0).2.2.2.2.1.1)
    (inf_part hWi) (by rw [inf_dom hZi, inf_dom (hInv 0).2.2.2.2.1.1]) (hZ 0).2.2
    (hInv 0).2.2.2.2.1.2.2
  obtain ⟨V, ⟨⟨hV, hVc⟩, hBV, hVZ⟩, hVE⟩ := hE Z ⟨⟨hZi, hBZ, hZW⟩, hZC⟩
  have hbm := bm_of_fit hV (inf_part hZi) hVZ
  have hge : fd (M 0) ≤ fd V := by
    rw [hM0]
    exact stage_ge hU₀ hZi (hM0 ▸ hMZ 0) hU₀m ((prec_fin_fin hB hV).mp hBV).1 hbm
  have hstep : ∀ i, PrecEqPartition (partitionStar (M i)) (M (i + 1)) ∧
      (M (i + 1)).encard = (M i).encard + 1 := by
    intro i
    obtain ⟨Y, -, hl⟩ := hleg i
    exact ⟨hl.2.1, hl.2.2.1⟩
  obtain ⟨i, hi⟩ := stage_lemma (fun i => (hInv i).1) hstep hMZ hZi hge hbm
  have hVM := mem_fbs (B := B) hV hBV hVc hZi hVZ (hInv i).1 (hMZ i) hi
  obtain ⟨hMi, -, hMX, hXC, ⟨hXi, -, hXW⟩, k, hk, hdk⟩ := hInv i
  obtain ⟨⟨hQ, hQC⟩, hdQ⟩ := dense_coarsen hC hMi hXC hMX hk hdk hVM
  exact ⟨V, ⟨⟨⟨hV, hVc⟩, hBV, fit_sub hV hZi (inf_part hWi) hVZ hZW⟩, hVE⟩, _,
    ⟨nbhd_sub hQ hXi (inf_part hWi) hXW, hQC⟩, hdQ⟩

/-- The heart of Carlson's Lemma: a set `D` that is `C`-dense in `(A, Y)^(k)*` contains `(A, X̄)^(k)*` for some
`X̄` in `(A, Y)^ω ∩ C`. -/
private lemma core {C : Set (Set (Set ℕ))} (hC : IsRamseyPartitionFamily C)
    {A Y : Set (Set ℕ)} (hA : A ∈ omegaFinPartitions) (hApos : 0 < fd A) {k : ℕ}
    (hAk : A.encard = k) (hY : Y ∈ C) (hAY : IsCoarserThan A Y) (D : Set (Set (Set ℕ)))
    (hD : IsCDense C A Y k D) :
    ∃ Xb ∈ dualEllentuckNbhd A Y ∩ C, ∀ U ∈ dualEllentuckStarNbhd A Xb k, U ∈ D := by
  have hYi := memC_inf hC hY
  obtain ⟨⟨hWi, hAW, hWY⟩, hWC⟩ := meet_nbhd hC hA hY hAY
  set W := meetP A Y
  have hDW := dense_mono hD hWi (inf_part hYi) hWY
  obtain ⟨U₀, ⟨⟨⟨hU₀, hU₀c⟩, hAU₀, hU₀W⟩, hU₀D⟩, X₀, ⟨⟨hX₀i, hU₀X₀, hX₀W⟩, hX₀C⟩, hd₀⟩ :=
    claim4 hC hA hApos hAk hWC hAW D hDW
  let Inv : Set (Set ℕ) → Set (Set ℕ) → Prop := fun M X =>
    M ∈ omegaFinPartitions ∧ PrecEqPartition A M ∧ M ∈ Full A D k ∧
      PrecEqPartition (partitionStar M) X ∧ X ∈ C ∧ X ∈ dualEllentuckNbhd A W ∧
      ∃ m : ℕ, (partitionStar M).encard = m ∧ IsCDense C (partitionStar M) X m (Full A D k)
  have hU₀m := allMeet_same hA hU₀.1 hAU₀ (by rw [hU₀c, hAk])
  have hI0 : Inv U₀ X₀ := by
    refine ⟨hU₀, hAU₀, fun V hV => ?_, hU₀X₀, hX₀C,
      ⟨hX₀i, prec_trans (fin_part hA) (star_isPartition hU₀) (inf_part hX₀i)
        (prec_to_star hA hU₀ hAU₀) hU₀X₀, hX₀W⟩, k + 1,
      by rw [encard_partitionStar hU₀, hU₀c]; push_cast; rfl, hd₀⟩
    rw [coarsening_eq hA hU₀ hAU₀ (by rw [hU₀c, hAk]) hV]
    exact hU₀D
  have h0 : U₀ ∈ omegaFinPartitions ∧ X₀ ∈ C ∧ IsDualEllentuckPair (partitionStar U₀) X₀ :=
    ⟨hU₀, hX₀C, (star_fin hU₀).1, hX₀i, coarser_of_prec (star_isPartition hU₀) (inf_part hX₀i) hU₀X₀⟩
  have step : ∀ S X Y, Inv S X → Y ∈ dualEllentuckNbhd (partitionStar S) X ∩ C →
      ∃ S' X', LegalNext C S Y S' X' ∧ Inv S' X' ∧ True := by
    rintro M X Y' ⟨hM, hAM, -, hMX, -, ⟨hXi, -, hXW⟩, m, hm, hdm⟩ ⟨⟨hY'i, hMY', hY'X⟩, hY'C⟩
    have hMs := star_fin hM
    have hdY := dense_mono hdm hY'i (inf_part hXi) hY'X
    obtain ⟨U', ⟨⟨⟨hU', hU'c⟩, hMU', hU'Y'⟩, hU'G⟩, X', ⟨⟨hX'i, hU'X', hX'Y'⟩, hX'C⟩, hd'⟩ :=
      claim4 hC hMs.1 (star_pos hM) hm hY'C hMY' (Full A D k) hdY
    have hAMs := prec_to_star hA hM hAM
    have hAU' := prec_trans (fin_part hA) hMs.1.1 hU'.1 hAMs hMU'
    have hY'W : IsCoarserThan Y' W := coarser_trans (inf_part hY'i) (inf_part hXi) (inf_part hWi)
      (by rw [inf_dom hY'i, inf_dom hXi]) hY'X hXW
    have hd'' : IsCDense C (partitionStar U') X' (m + 1) (Full A D k) := by
      intro Y'' hY''
      obtain ⟨T, ⟨⟨hTf, hTc⟩, hU'T, hTY⟩, hTF⟩ := hd' Y'' hY''
      refine ⟨T, ⟨⟨hTf, hTc⟩, hU'T, hTY⟩, ?_⟩
      have hMT : PrecEqPartition (partitionStar M) T :=
        prec_trans hMs.1.1 (star_isPartition hU') hTf.1
          (prec_trans hMs.1.1 hU'.1 (star_isPartition hU') hMU' (prec_star_self hU')) hU'T
      exact full_step hA hAk hMs.1 hAMs hm hTf hMT (by rw [hTc, hm]; push_cast; rfl) hTF
    refine ⟨U', X', ⟨hU', hMU', by rw [hU'c, ← hm, encard_partitionStar hM], hU'Y',
      ⟨hX'i, hU'X', hX'Y'⟩, hX'C⟩, ⟨hU', hAU', hU'G, hU'X', hX'C,
      ⟨hX'i, prec_trans (fin_part hA) (star_isPartition hU') (inf_part hX'i)
        (prec_to_star hA hU' hAU') hU'X', coarser_trans (inf_part hX'i) (inf_part hY'i)
        (inf_part hWi) (by rw [inf_dom hX'i, inf_dom hY'i]) hX'Y' hY'W⟩, m + 1, ?_, hd''⟩, trivial⟩
    rw [encard_partitionStar hU', hU'c]
    push_cast
    rfl
  obtain ⟨M, Xs, Z, hM0, -, hInv, hleg, -, hZC, hZ⟩ :=
    game_lemma hC Inv (fun _ _ _ _ => True) h0 hI0 step
  have hZi := memC_inf hC hZC
  have hMZ : ∀ i, PrecEqPartition (M i) Z := fun i => (hZ i).2.1
  have hAZ : PrecEqPartition A Z :=
    prec_trans (fin_part hA) (fin_part (hInv 0).1) (inf_part hZi) (hInv 0).2.1 (hMZ 0)
  have hZW : IsCoarserThan Z W := coarser_trans (inf_part hZi) (inf_part (hInv 0).2.2.2.2.2.1.1)
    (inf_part hWi) (by rw [inf_dom hZi, inf_dom (hInv 0).2.2.2.2.2.1.1]) (hZ 0).2.2
    (hInv 0).2.2.2.2.2.1.2.2
  have hZY : IsCoarserThan Z Y := coarser_trans (inf_part hZi) (inf_part hWi) (inf_part hYi)
    (by rw [inf_dom hZi, inf_dom hWi]) hZW hWY
  refine ⟨Z, ⟨⟨hZi, hAZ, hZY⟩, hZC⟩, ?_⟩
  rintro U ⟨⟨hU, hUc⟩, hAU, hUZ⟩
  have hbm := bm_of_fit hU (inf_part hZi) hUZ
  have hge : fd (M 0) ≤ fd U := by
    rw [hM0]
    exact stage_ge hU₀ hZi (hM0 ▸ hMZ 0) hU₀m
      ((prec_fin_fin hA hU).mp hAU).1 hbm
  have hstep : ∀ i, PrecEqPartition (partitionStar (M i)) (M (i + 1)) ∧
      (M (i + 1)).encard = (M i).encard + 1 := by
    intro i
    obtain ⟨Y, -, hl⟩ := hleg i
    exact ⟨hl.2.1, hl.2.2.1⟩
  obtain ⟨i, hi⟩ := stage_lemma (fun i => (hInv i).1) hstep hMZ hZi hge hbm
  exact (hInv i).2.2.1 U (mem_fbs hU hAU hUc hZi hUZ (hInv i).1 (hMZ i) hi)

/-! ### Lifting an `n`-block partition to an extension of `U^*` (used for Claim 4*) -/

/-- Let `U^* ≼ X̄` and let `V ∈ (S₀, X̄)^(n)*` reach beyond `Dom(U)`, with trace `ρ` on `Dom(U^*)`. Then `V` is the
meet `ρ ⊓ T` of `ρ` with some `T ∈ (U^*, X̄)^(|U^*|)*`. -/
private lemma lift_exists {S₀ U Xb V ρ : Set (Set ℕ)} {n : ℕ} (hS₀ : S₀ ∈ omegaFinPartitions)
    (hS₀n : S₀.encard = n) (hU : U ∈ omegaFinPartitions) (hS₀U : fd S₀ ≤ fd U)
    (hXb : Xb ∈ omegaInfPartitions) (hUX : PrecEqPartition (partitionStar U) Xb)
    (hV : V ∈ dualEllentuckStarNbhd S₀ Xb n) (hdV : fd U < fd V) (hρ : ρ ∈ omegaFinPartitions)
    (hρd : fd ρ = fd U + 1) (hρV : ∀ x y, x < fd U + 1 → y < fd U + 1 → (PR ρ x y ↔ PR V x y)) :
    ∃ T, T ∈ omegaFinPartitions ∧ T.encard = (partitionStar U).encard ∧
      PrecEqPartition (partitionStar U) T ∧ IsCoarserThan (partitionStar T) Xb ∧
      (∀ x y, x < fd ρ → y < fd ρ → PR T x y → PR ρ x y) ∧ meetP ρ T = V := by
  classical
  obtain ⟨⟨hVf, hVc⟩, hS₀V, hVX⟩ := hV
  set d := fd U
  have hXbd : ∀ z, z ∈ partitionDom Xb := fun z => by rw [inf_dom hXb]; trivial
  have hVX' := (coarser_star hVf (inf_part hXb)).mp hVX
  have hVm := allMeet_same hS₀ hVf.1 hS₀V (by rw [hVc, hS₀n])
  have hUs := star_fin hU
  have hUX' := (prec_fin_inf hUs.1 hXb).mp hUX
  rw [hUs.2] at hUX'
  let γ : ℕ → ℕ := fun x => if bmin Xb x ≤ d then bmin Xb x else bmin V x
  have hγ : ∀ x, x < fd V → γ x ≤ d ∧ PR V x (γ x) := by
    intro x hx
    by_cases h : bmin Xb x ≤ d
    · have hγx : γ x = bmin Xb x := by simp only [γ, h, ↓reduceIte]
      rw [hγx]
      refine ⟨h, hVX'.1 x _ hx (lt_of_le_of_lt (bmin_le (hXbd x)) hx) (bmin_PR (hXbd x))⟩
    · have hγx : γ x = bmin V x := by simp only [γ, h, ↓reduceIte]
      rw [hγx]
      obtain ⟨b, hb, hxb⟩ := hVm x ((mem_dom_fin hVf).mpr hx)
      have := bmin_le_of hxb
      exact ⟨by omega, bmin_PR ((mem_dom_fin hVf).mpr hx)⟩
  have hγsmall : ∀ x, x ≤ d → γ x = bmin Xb x ∧ PR (partitionStar U) x (γ x) := by
    intro x hx
    have hle := bmin_le (P := Xb) (hXbd x)
    have : bmin Xb x ≤ d := by omega
    have hγx : γ x = bmin Xb x := by simp only [γ, this, ↓reduceIte]
    rw [hγx]
    exact ⟨rfl, (hUX' x _ (by omega) (by omega)).mpr (bmin_PR (hXbd x))⟩
  let r : ℕ → ℕ → Prop := fun x y => PR V x y ∧ PR (partitionStar U) (γ x) (γ y)
  have hr : EqvOn (Iio (fd V)) r := by
    refine ⟨fun x hx => ⟨PR.refl ((mem_dom_fin hVf).mpr hx), PR.refl ?_⟩,
      fun _ _ _ _ h => ⟨h.1.symm, h.2.symm⟩,
      fun _ _ _ _ _ _ h1 h2 => ⟨h1.1.trans hVf.1 h2.1, h1.2.trans (star_isPartition hU) h2.2⟩⟩
    rw [mem_dom_fin hUs.1, hUs.2]
    have := (hγ x hx).1
    omega
  obtain ⟨hT, hTd⟩ := fin_of (isPartition_ofRel hr) (dom_ofRel hr)
  have hTPR : ∀ x y, PR (ofRel (Iio (fd V)) r) x y ↔ x < fd V ∧ y < fd V ∧ r x y :=
    fun x y => PR_ofRel hr
  have hUT : PrecEqPartition (partitionStar U) (ofRel (Iio (fd V)) r) := by
    rw [prec_fin_fin hUs.1 hT, hUs.2, hTd]
    refine ⟨by omega, fun x y hx hy => ?_⟩
    obtain ⟨-, hxγ⟩ := hγsmall x (by omega)
    obtain ⟨-, hyγ⟩ := hγsmall y (by omega)
    rw [hTPR]
    constructor
    · intro h
      refine ⟨by omega, by omega, hVX'.1 x y (by omega) (by omega) ((hUX' x y hx hy).mp h), ?_⟩
      exact (hxγ.symm.trans (star_isPartition hU) h).trans (star_isPartition hU) hyγ
    · rintro ⟨-, -, -, h⟩
      exact (hxγ.trans (star_isPartition hU) h).trans (star_isPartition hU) hyγ.symm
  have hTm : AllMeet (ofRel (Iio (fd V)) r) (Iio (d + 1)) := by
    intro x hx
    rw [mem_dom_fin hT, hTd] at hx
    obtain ⟨hγd, hxγ⟩ := hγ x hx
    obtain ⟨-, hγγ⟩ := hγsmall (γ x) hγd
    exact ⟨γ x, by simp only [Set.mem_Iio]; omega, (hTPR _ _).mpr ⟨hx, by omega, hxγ, hγγ⟩⟩
  have hFY : ∀ x y, x < fd ρ → y < fd ρ → PR (ofRel (Iio (fd V)) r) x y → PR ρ x y := by
    intro x y hx hy h
    rw [hρd] at hx hy
    exact (hρV x y hx hy).mpr ((hTPR x y).mp h).2.2.1
  refine ⟨_, hT, ?_, hUT, ?_, hFY, ?_⟩
  · apply card_of_allMeet hUs.1.1 hT.1 hUT
    rw [star_dom hU]
    exact hTm
  · rw [coarser_star hT (inf_part hXb), hTd]
    refine ⟨fun x y hx hy h => (hTPR x y).mpr ⟨hx, hy, hVX'.1 x y hx hy h, ?_⟩, hVX'.2⟩
    have hγeq : γ x = γ y := by
      simp only [γ, bmin_congr (inf_part hXb) h, bmin_congr hVf.1 (hVX'.1 x y hx hy h)]
    rw [hγeq]
    exact PR.refl (by rw [mem_dom_fin hUs.1, hUs.2]; have := (hγ y hy).1; omega)
  · have hρp := hρ.1
    apply eq_of_PR (meet_part hρ hT.1 hFY) hVf.1
    intro x y
    rw [meet_PR hρ hT.1 hFY, mem_dom_fin hT, mem_dom_fin hT, hTd]
    constructor
    · rintro ⟨hx, hy, h | ⟨a, ha, b, hb, hax, hby, hab⟩⟩
      · exact ((hTPR x y).mp h).2.2.1
      · rw [hρd] at ha hb
        exact ((((hTPR a x).mp hax).2.2.1.symm.trans hVf.1 ((hρV a b ha hb).mp hab)).trans hVf.1
          ((hTPR b y).mp hby).2.2.1)
    · intro h
      have hx := (mem_dom_fin hVf).mp h.left
      have hy := (mem_dom_fin hVf).mp h.right
      obtain ⟨hγx, hxγ⟩ := hγ x hx
      obtain ⟨hγy, hyγ⟩ := hγ y hy
      obtain ⟨-, hγγx⟩ := hγsmall (γ x) hγx
      obtain ⟨-, hγγy⟩ := hγsmall (γ y) hγy
      refine ⟨hx, hy, Or.inr ⟨γ x, by rw [hρd]; omega, γ y, by rw [hρd]; omega, ?_, ?_, ?_⟩⟩
      · exact ((hTPR _ _).mpr ⟨hx, by omega, hxγ, hγγx⟩).symm
      · exact ((hTPR _ _).mpr ⟨hy, by omega, hyγ, hγγy⟩).symm
      · exact (hρV _ _ (by omega) (by omega)).mpr ((hxγ.symm.trans hVf.1 h).trans hVf.1 hyγ)

/-- A coarsening in `(S₀, T)^n` of a partition `T` fitting `X` lies in `(S₀, X)^(n)*`, with the domain of `T`. -/
private lemma fbs_star {S₀ T V X : Set (Set ℕ)} {n : ℕ} (hT : T ∈ omegaFinPartitions)
    (hX : IsPartition X) (hTX : IsCoarserThan (partitionStar T) X) (hV : V ∈ finiteBlockSet S₀ T n) :
    V ∈ dualEllentuckStarNbhd S₀ X n ∧ fd V = fd T := by
  obtain ⟨hVf, hVd, hS₀V, hVT, hVc⟩ := hV
  have hfd : fd V = fd T := by simp only [fd, hVd]
  exact ⟨⟨⟨hVf, hVc⟩, hS₀V, fit_of_coarser hT hVf hX hfd hVT hTX⟩, hfd⟩
/-- Halbeisen 12.4. Carlson's Lemma: for a Ramsey partition-family `C`, an `r`-colouring of the finite partitions
with `n` blocks, and a dual Ellentuck neighbourhood `(S₀, X₀)^ω` with `|S₀| = n` and `X₀ ∈ 𝒞`, some infinite
partition `Xbar` in `C` and in `(S₀, X₀)^ω` has a monochromatic star-neighbourhood `(S₀, Xbar)^(n)*`. -/
theorem carlson_lemma (C : Set (Set (Set ℕ))) (hC : IsRamseyPartitionFamily C)
    (r n : ℕ) (hr : 0 < r) (hn : 0 < n) (colour : Set (Set ℕ) → Fin r)
    (S₀ X₀ : Set (Set ℕ)) (hS₀ : IsDualEllentuckPair S₀ X₀) (hcard : S₀.encard = (n : ℕ∞)) (hX₀ : X₀ ∈ C) :
    ∃ Xbar ∈ dualEllentuckNbhd S₀ X₀ ∩ C, ∃ c : Fin r, ∀ U ∈ dualEllentuckStarNbhd S₀ Xbar n, colour U = c := by
  have _ := hr
  obtain ⟨c, X', ⟨⟨hX'i, hSX', hX'X⟩, hX'C⟩, hd⟩ :=
    colour_dense_aux hC r n colour S₀ X₀ hS₀ hcard hX₀
  have hpos : 0 < fd S₀ := pos_fd hS₀.1 (Set.encard_pos.mp (by rw [hcard]; exact_mod_cast hn))
  obtain ⟨Xb, ⟨⟨hXbi, hSXb, hXbX'⟩, hXbC⟩, hall⟩ := core hC hS₀.1 hpos hcard hX'C
    (coarser_of_prec hS₀.1.1 (inf_part hX'i) hSX') _ hd
  exact ⟨Xb, ⟨nbhd_sub ⟨hXbi, hSXb, hXbX'⟩ hX'i (inf_part hS₀.2.1) hX'X, hXbC⟩, c,
    fun U hU => (hall U hU).2⟩

/-- Halbeisen 12.4 (within the proof, unnumbered: colour_class_dense). In the setting of the lemma (so with
`X₀ ∈ 𝒞`), for every colouring of the finite partitions with `n` blocks by `r` colours, some colour `c` and some
`X'` in `(S₀, X₀)^ω ∩ 𝒞` make the set of `n`-block partitions of that colour `𝒞`-dense in `(S₀, X')^(n)*`. -/
theorem exists_colour_class_dense (C : Set (Set (Set ℕ))) (hC : IsRamseyPartitionFamily C)
    (r n : ℕ) (hr : 0 < r) (hn : 0 < n) (colour : Set (Set ℕ) → Fin r)
    (S₀ X₀ : Set (Set ℕ)) (hS₀ : IsDualEllentuckPair S₀ X₀) (hcard : S₀.encard = (n : ℕ∞)) (hX₀ : X₀ ∈ C) :
    ∃ c : Fin r, ∃ X' ∈ dualEllentuckNbhd S₀ X₀ ∩ C,
      IsCDense C S₀ X' n {U | U ∈ omegaFiniteNBlocks n ∧ colour U = c} := by
  have _ := hr
  have _ := hn
  exact colour_dense_aux hC r n colour S₀ X₀ hS₀ hcard hX₀

/-- Halbeisen 12.4 (within the proof, Claim 1). In the setting of the proof, where the set `D₀ ⊆ (ω)^(n)` is
`𝒞`-dense in `(S₀, X₀)^(n)*`, there are `Z₀` in `(S₀, X₀)^ω ∩ 𝒞` and `Stilde` in `(S₀, Z₀)^(<ω)*` such that for
every `S` in `(Stilde, Z₀)^(<ω)*` some member of `D₀` lies in `(S₀, S)^n`. -/
theorem exists_coarsening_hitting_D0 (C : Set (Set (Set ℕ))) (hC : IsRamseyPartitionFamily C)
    (n : ℕ) (hn : 0 < n) (S₀ X₀ : Set (Set ℕ)) (hS₀ : IsDualEllentuckPair S₀ X₀)
    (hcard : S₀.encard = (n : ℕ∞)) (hX₀ : X₀ ∈ C)
    (D₀ : Set (Set (Set ℕ))) (hD₀n : D₀ ⊆ omegaFiniteNBlocks n) (hD₀ : IsCDense C S₀ X₀ n D₀) :
    ∃ Z₀ ∈ dualEllentuckNbhd S₀ X₀ ∩ C, ∃ Stilde ∈ dualEllentuckStarNbhdLt S₀ Z₀,
      ∀ S ∈ dualEllentuckStarNbhdLt Stilde Z₀, (finiteBlockSet S₀ S n ∩ D₀).Nonempty := by
  have _ := hD₀n
  have hFY := (coarser_fin hS₀.1 (inf_part hS₀.2.1)).mp hS₀.2.2
  obtain ⟨⟨hWi, hSW, hWX⟩, hWC⟩ := meet_nbhd hC hS₀.1 hX₀ hS₀.2.2
  have hpos : 0 < fd S₀ := pos_fd hS₀.1 (Set.encard_pos.mp (by rw [hcard]; exact_mod_cast hn))
  obtain ⟨Z₀, ⟨hZ₀, hZ₀C⟩, St, hSt, hall⟩ := claim1 hC hS₀.1 hpos hWC hSW n D₀
    (dense_mono hD₀ hWi (inf_part hS₀.2.1) hWX)
  exact ⟨Z₀, ⟨nbhd_sub hZ₀ hWi (inf_part hS₀.2.1) hWX, hZ₀C⟩, St, hSt, hall⟩

/-- Halbeisen 12.4 (within the proof, Claim 4*, left to the reader). In the setting of the proof (`D₀ ⊆ (ω)^(n)`
is `𝒞`-dense in `(S₀, X₀)^(n)*`), let `U` lie in `(S₀, X₀)^(n+i)*` with `(S₀, U)^n ⊆ D₀`, and let `Y` lie in
`(U*, X₀)^ω ∩ 𝒞` be such that the partitions `T` of `(U, Y)^(n+i+1)*` with `(S₀, T)^n ⊆ D₀` are `𝒞`-dense in
`(U, Y)^(n+i+1)*`. Then there are `U'` in `(U*, Y)^(n+i+1)*` and `X` in `(U'*, Y)^ω ∩ 𝒞` such that the analogous set
of `(U', X)^(n+i+2)*` is `𝒞`-dense in `(U', X)^(n+i+2)*` and `(S₀, U')^n ⊆ D₀`. The book's statement takes both
densities at the level `(n+1)*`, which agrees with the levels of the sets only for `i = 0` (Claim 4); each density
is taken here at the level of the set it concerns, as in the proof's sets `E_{i+1}`. -/
theorem exists_extension_step (C : Set (Set (Set ℕ))) (hC : IsRamseyPartitionFamily C)
    (n i : ℕ) (hn : 0 < n) (S₀ X₀ : Set (Set ℕ)) (hS₀ : IsDualEllentuckPair S₀ X₀)
    (hcard : S₀.encard = (n : ℕ∞)) (hX₀ : X₀ ∈ C)
    (D₀ : Set (Set (Set ℕ))) (hD₀n : D₀ ⊆ omegaFiniteNBlocks n) (hD₀ : IsCDense C S₀ X₀ n D₀)
    (U Y : Set (Set ℕ))
    (hU : U ∈ dualEllentuckStarNbhd S₀ X₀ (n + i)) (hUD : ∀ V ∈ finiteBlockSet S₀ U n, V ∈ D₀)
    (hY : Y ∈ dualEllentuckNbhd (partitionStar U) X₀ ∩ C)
    (hdense : IsCDense C U Y (n + i + 1)
      {T | T ∈ dualEllentuckStarNbhd U Y (n + i + 1) ∧ ∀ V ∈ finiteBlockSet S₀ T n, V ∈ D₀}) :
    ∃ U' ∈ dualEllentuckStarNbhd (partitionStar U) Y (n + i + 1),
      ∃ X ∈ dualEllentuckNbhd (partitionStar U') Y ∩ C,
        IsCDense C U' X (n + i + 2)
          {T | T ∈ dualEllentuckStarNbhd U' X (n + i + 2) ∧ ∀ V ∈ finiteBlockSet S₀ T n, V ∈ D₀} ∧
        ∀ V ∈ finiteBlockSet S₀ U' n, V ∈ D₀ := by
  classical
  have _ := hD₀n
  have _ := hdense
  have _ := hUD
  have _ := hn
  have _ := hX₀
  obtain ⟨⟨hUf, hUc⟩, hS₀U, -⟩ := hU
  obtain ⟨⟨hYi, hUY, hYX₀⟩, hYC⟩ := hY
  have hUs := star_fin hUf
  have hUsc : (partitionStar U).encard = ((n + i + 1 : ℕ) : ℕ∞) := by
    rw [encard_partitionStar hUf, hUc]
    push_cast
    rfl
  have hS₀Ud := (prec_fin_fin hS₀.1 hUf).mp hS₀U
  have hX₀i := hS₀.2.1
  -- the `n`-block coarsenings of `U^*` extending `S₀`
  let R : Set (Set (Set ℕ)) := finiteBlockSet S₀ (partitionStar U) n
  have hRfin : R.Finite := by
    apply ((Set.finite_Iio (fd U + 1)).finite_subsets.finite_subsets).subset
    intro ρ hρ b hb
    have : b ⊆ partitionDom ρ := Set.subset_sUnion_of_mem hb
    rw [hρ.2.1, star_dom hUf] at this
    exact this
  let χ : Set (Set ℕ) → Set (Set ℕ) → Fin 2 := fun ρ T => if meetP ρ T ∈ D₀ then 1 else 0
  -- Carlson's Lemma for each pattern in turn
  have hiter : ∀ F : Finset (Set (Set ℕ)), ↑F ⊆ R →
      ∃ Xb ∈ dualEllentuckNbhd (partitionStar U) Y ∩ C, ∀ ρ ∈ F, ∃ c : Fin 2,
        ∀ T ∈ dualEllentuckStarNbhd (partitionStar U) Xb (n + i + 1), χ ρ T = c := by
    intro F
    induction F using Finset.induction_on with
    | empty =>
      intro _
      exact ⟨Y, ⟨⟨hYi, hUY, coarser_refl (inf_part hYi)⟩, hYC⟩, fun ρ hρ => absurd hρ (by simp)⟩
    | insert ρ F hρF ih =>
      intro hsub
      obtain ⟨Xb, ⟨⟨hXbi, hUXb, hXbY⟩, hXbC⟩, hall⟩ := ih (fun x hx => hsub (by simp [hx]))
      obtain ⟨Xb', ⟨⟨hXb'i, hUXb', hXb'Xb⟩, hXb'C⟩, c, hc⟩ := carlson_lemma C hC 2 (n + i + 1)
        (by norm_num) (by omega) (χ ρ) (partitionStar U) Xb
        ⟨hUs.1, hXbi, coarser_of_prec (star_isPartition hUf) (inf_part hXbi) hUXb⟩ hUsc hXbC
      refine ⟨Xb', ⟨⟨hXb'i, hUXb', coarser_trans (inf_part hXb'i) (inf_part hXbi) (inf_part hYi)
        (by rw [inf_dom hXb'i, inf_dom hXbi]) hXb'Xb hXbY⟩, hXb'C⟩, fun ρ' hρ' => ?_⟩
      rcases Finset.mem_insert.mp hρ' with rfl | hρ'
      · exact ⟨c, hc⟩
      · obtain ⟨c', hc'⟩ := hall ρ' hρ'
        exact ⟨c', fun T hT => hc' T (star_sub hT hXb'i (inf_part hXbi) hXb'Xb)⟩
  obtain ⟨Xb, ⟨⟨hXbi, hUXb, hXbY⟩, hXbC⟩, hmono⟩ := hiter hRfin.toFinset (by simp)
  have hXbX₀ : IsCoarserThan Xb X₀ := coarser_trans (inf_part hXbi) (inf_part hYi) (inf_part hX₀i)
    (by rw [inf_dom hXbi, inf_dom hYi]) hXbY hYX₀
  have hS₀Xb : PrecEqPartition S₀ Xb := prec_trans hS₀.1.1 (star_isPartition hUf) (inf_part hXbi)
    (prec_to_star hS₀.1 hUf hS₀U) hUXb
  have hUXb' := (prec_fin_inf hUs.1 hXbi).mp hUXb
  rw [hUs.2] at hUXb'
  -- every member of `(S₀, X̄)^(n)*` beyond `Dom(U)` lies in `D₀`
  have hgood : ∀ V ∈ dualEllentuckStarNbhd S₀ Xb n, fd U < fd V → V ∈ D₀ := by
    intro V hV hdV
    obtain ⟨⟨hVf, hVc⟩, hS₀V, hVXb⟩ := hV
    have hVXb' := (coarser_star hVf (inf_part hXbi)).mp hVXb
    have hVm := allMeet_same hS₀.1 hVf.1 hS₀V (by rw [hVc, hcard])
    have hle : Iio (fd U + 1) ⊆ partitionDom V := by
      intro z hz
      rw [mem_dom_fin hVf]
      simp only [Set.mem_Iio] at hz
      omega
    obtain ⟨hρ, hρd⟩ := restr_fin hVf.1 hle
    have hρPR : ∀ x y, PR (restr V (fd U + 1)) x y ↔ x < fd U + 1 ∧ y < fd U + 1 ∧ PR V x y :=
      fun x y => restr_PR hVf.1 hle
    have hS₀Vd := (prec_fin_fin hS₀.1 hVf).mp hS₀V
    have hS₀ρ : PrecEqPartition S₀ (restr V (fd U + 1)) := by
      rw [prec_fin_fin hS₀.1 hρ, hρd]
      refine ⟨by omega, fun x y hx hy => ?_⟩
      rw [hS₀Vd.2 x y hx hy, hρPR]
      exact ⟨fun h => ⟨by omega, by omega, h⟩, fun h => h.2.2⟩
    have hρm : AllMeet (restr V (fd U + 1)) (Iio (fd S₀)) := by
      intro x hx
      rw [mem_dom_fin hρ, hρd] at hx
      obtain ⟨b, hb, hxb⟩ := hVm x ((mem_dom_fin hVf).mpr (by omega))
      exact ⟨b, hb, (hρPR x b).mpr ⟨hx, by omega, hxb⟩⟩
    have hρR : restr V (fd U + 1) ∈ R := by
      refine ⟨hρ, by rw [dom_fin hρ, star_dom hUf, hρd], hS₀ρ, ?_, ?_⟩
      · rw [coarser_fin hρ (star_isPartition hUf), hρd]
        intro x y hx hy h
        exact (hρPR x y).mpr ⟨hx, hy, hVXb'.1 x y (by omega) (by omega) ((hUXb' x y hx hy).mp h)⟩
      · rw [card_of_allMeet hS₀.1.1 hρ.1 hS₀ρ (by rw [dom_fin hS₀.1]; exact hρm), hcard]
    set ρ := restr V (fd U + 1) with hρ_def
    obtain ⟨c, hc⟩ := hmono ρ (by simpa using hρR)
    -- the colour of the pattern `ρ` is `1`
    have hρXb : IsCoarserThan ρ Xb := by
      rw [coarser_fin hρ (inf_part hXbi), hρd]
      intro x y hx hy h
      exact (hρPR x y).mpr ⟨hx, hy, hVXb'.1 x y (by omega) (by omega) h⟩
    obtain ⟨⟨hY'i, hρY', hY'Xb⟩, hY'C⟩ := meet_nbhd hC hρ hXbC hρXb
    have hY'X₀ : IsCoarserThan (meetP ρ Xb) X₀ := coarser_trans (inf_part hY'i) (inf_part hXbi)
      (inf_part hX₀i) (by rw [inf_dom hY'i, inf_dom hXbi]) hY'Xb hXbX₀
    obtain ⟨V', ⟨⟨hV'f, hV'c⟩, hS₀V', hV'Y'⟩, hV'D⟩ := hD₀ (meetP ρ Xb)
      ⟨⟨hY'i, prec_trans hS₀.1.1 hρ.1 (inf_part hY'i) hS₀ρ hρY', hY'X₀⟩, hY'C⟩
    have hV'Xb : IsCoarserThan (partitionStar V') Xb := fit_sub hV'f hY'i (inf_part hXbi) hV'Y' hY'Xb
    have hdV' : fd U < fd V' := by
      have := stage_ge hρ hY'i hρY' hρm ((prec_fin_fin hS₀.1 hV'f).mp hS₀V').1
        (bm_of_fit hV'f (inf_part hY'i) hV'Y')
      omega
    have hρY'' := (prec_fin_inf hρ hY'i).mp hρY'
    rw [hρd] at hρY''
    have hV'Y'' := (coarser_star hV'f (inf_part hY'i)).mp hV'Y'
    have hS₀V'd := (prec_fin_fin hS₀.1 hV'f).mp hS₀V'
    have hS₀ρd := (prec_fin_fin hS₀.1 hρ).mp hS₀ρ
    have hρV' : ∀ x y, x < fd U + 1 → y < fd U + 1 → (PR ρ x y ↔ PR V' x y) := by
      intro x y hx hy
      constructor
      · intro h
        exact hV'Y''.1 x y (by omega) (by omega) ((hρY'' x y hx hy).mp h)
      · intro h
        obtain ⟨a, ha, hxa⟩ := hρm x ((mem_dom_fin hρ).mpr (by omega))
        obtain ⟨b, hb, hyb⟩ := hρm y ((mem_dom_fin hρ).mpr (by omega))
        simp only [Set.mem_Iio] at ha hb
        have hV'xa := hV'Y''.1 x a (by omega) (by omega) ((hρY'' x a hx (by omega)).mp hxa)
        have hV'yb := hV'Y''.1 y b (by omega) (by omega) ((hρY'' y b hy (by omega)).mp hyb)
        have hab : PR V' a b := (hV'xa.symm.trans hV'f.1 h).trans hV'f.1 hV'yb
        have hab' : PR ρ a b := (hS₀ρd.2 a b ha hb).mp ((hS₀V'd.2 a b ha hb).mpr hab)
        exact (hxa.trans hρ.1 hab').trans hρ.1 hyb.symm
    obtain ⟨T', hT'f, hT'c, hUT', hT'Xb, -, hT'eq⟩ := lift_exists hS₀.1 hcard hUf hS₀Ud.1 hXbi hUXb
      ⟨⟨hV'f, hV'c⟩, hS₀V', hV'Xb⟩ hdV' hρ hρd hρV'
    have hc1 : c = 1 := by
      rw [← hc T' ⟨⟨hT'f, by rw [hT'c, hUsc]⟩, hUT', hT'Xb⟩]
      simp [χ, hT'eq, hV'D]
    -- now `V` itself
    have hρV : ∀ x y, x < fd U + 1 → y < fd U + 1 → (PR ρ x y ↔ PR V x y) := by
      intro x y hx hy
      rw [hρPR]
      exact ⟨fun h => h.2.2, fun h => ⟨hx, hy, h⟩⟩
    obtain ⟨T, hTf, hTc, hUT, hTXb, -, hTeq⟩ := lift_exists hS₀.1 hcard hUf hS₀Ud.1 hXbi hUXb
      ⟨⟨hVf, hVc⟩, hS₀V, hVXb⟩ hdV hρ hρd hρV
    have := hc T ⟨⟨hTf, by rw [hTc, hUsc]⟩, hUT, hTXb⟩
    rw [hc1] at this
    simp only [χ] at this
    split_ifs at this with hmem
    · rw [← hTeq]
      exact hmem
    · exact absurd this (by decide)
  -- the conclusion
  obtain ⟨U', hU'mem, hU'Xb, hUU'd, -⟩ := star_nonempty hUs.1 hXbi hUXb hUsc
  obtain ⟨⟨hU'f, hU'c⟩, hUU', hU'fit⟩ := hU'mem
  rw [hUs.2] at hUU'd
  refine ⟨U', ⟨⟨hU'f, hU'c⟩, hUU', fit_sub hU'f hXbi (inf_part hYi) hU'fit hXbY⟩, Xb,
    ⟨⟨hXbi, hU'Xb, hXbY⟩, hXbC⟩, ?_, ?_⟩
  · rintro Y'' ⟨⟨hY''i, hU'Y'', hY''Xb⟩, hY''C⟩
    obtain ⟨T₁, ⟨⟨hT₁f, hT₁c⟩, hU'T₁, -⟩, hT₁Y'', hU'T₁d, -⟩ :=
      star_nonempty hU'f hY''i hU'Y'' hU'c
    obtain ⟨T₂, hT₂f, hT₁T₂d, hT₁T₂, hT₂Y'', hT₂c, -⟩ := ext_exists hY''i (star_fin hT₁f).1 hT₁Y''
    rw [(star_fin hT₁f).2] at hT₁T₂d
    have hU'T₂ : PrecEqPartition U' T₂ := prec_trans hU'f.1 hT₁f.1 hT₂f.1 hU'T₁
      (prec_trans hT₁f.1 (star_isPartition hT₁f) hT₂f.1 (prec_star_self hT₁f) hT₁T₂)
    have hT₂fit : IsCoarserThan (partitionStar T₂) Y'' :=
      coarser_of_prec (star_isPartition hT₂f) (inf_part hY''i) hT₂Y''
    have hT₂c' : T₂.encard = ((n + i + 2 : ℕ) : ℕ∞) := by
      rw [hT₂c, encard_partitionStar hT₁f, hT₁c]
      push_cast
      ring
    refine ⟨T₂, ⟨⟨hT₂f, hT₂c'⟩, hU'T₂, hT₂fit⟩, ⟨⟨hT₂f, hT₂c'⟩, hU'T₂,
      fit_sub hT₂f hY''i (inf_part hXbi) hT₂fit hY''Xb⟩, fun V hV => ?_⟩
    obtain ⟨hVs, hVd⟩ := fbs_star hT₂f (inf_part hXbi)
      (fit_sub hT₂f hY''i (inf_part hXbi) hT₂fit hY''Xb) hV
    exact hgood V hVs (by omega)
  · intro V hV
    obtain ⟨hVs, hVd⟩ := fbs_star hU'f (inf_part hXbi)
      (coarser_of_prec (star_isPartition hU'f) (inf_part hXbi) hU'Xb) hV
    exact hgood V hVs (by omega)

end Halbeisen
