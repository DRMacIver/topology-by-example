/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.Order
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Splice
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Projection

/-!
# Guided iteration over a ground forcing poset

We parameterize `CaptureIteration.Plan V true` by an arbitrary ground forcing
poset `P₀ : ForcingPoset V`. Conditions at stage `i` are ordered pairs
`(p₀, p) ∈ P₀.P × C.pool i`. The local laws add a uniform `mix` axiom over
ground-model antichains so witness entries can be attached without altering
guides at earlier coordinates.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Boolean.GuidedIter

open TransitiveModel CapturePatterns CaptureIteration CaptureIteration.Plan

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {P₀ : ForcingPoset V} {C : Plan V true}
variable {i j k f g p q r p₀ q₀ r₀ x y u v e e' e'' n ξ η E : ZFSet.{u}}

/-- First coordinate of a Kuratowski pair, or `∅` otherwise. -/
def fst₀ (z : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sUnion (ZFSet.sep (fun a ↦ ∃ b ∈ ZFSet.sUnion z, z = ZFSet.pair a b) (ZFSet.sUnion z))

/-- Second coordinate of a Kuratowski pair, or `∅` otherwise. -/
def snd₀ (z : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sUnion (ZFSet.sep (fun b ↦ ∃ a ∈ ZFSet.sUnion z, z = ZFSet.pair a b) (ZFSet.sUnion z))

/-- The left component of a Kuratowski pair belongs to its union. -/
theorem left_mem_sUnion_pair (a b : ZFSet.{u}) : a ∈ ZFSet.sUnion (ZFSet.pair a b) :=
  ZFSet.mem_sUnion.mpr ⟨{a, b}, by simp [ZFSet.pair], by simp⟩

/-- The right component of a Kuratowski pair belongs to its union. -/
theorem right_mem_sUnion_pair (a b : ZFSet.{u}) : b ∈ ZFSet.sUnion (ZFSet.pair a b) :=
  ZFSet.mem_sUnion.mpr ⟨{a, b}, by simp [ZFSet.pair], by simp⟩

/-- First projection of an ordered pair. -/
@[simp]
theorem fst₀_pair (a b : ZFSet.{u}) : fst₀ (ZFSet.pair a b) = a := by
  ext z
  simp only [fst₀, ZFSet.mem_sUnion, ZFSet.mem_sep]
  constructor
  · rintro ⟨a', ⟨-, b', -, he⟩, hz⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact hz
  · intro hz
    exact ⟨a, ⟨ZFSet.mem_sUnion.mp (left_mem_sUnion_pair a b),
      b, ZFSet.mem_sUnion.mp (right_mem_sUnion_pair a b), rfl⟩, hz⟩

/-- Second projection of an ordered pair. -/
@[simp]
theorem snd₀_pair (a b : ZFSet.{u}) : snd₀ (ZFSet.pair a b) = b := by
  ext z
  simp only [snd₀, ZFSet.mem_sUnion, ZFSet.mem_sep]
  constructor
  · rintro ⟨b', ⟨-, a', -, he⟩, hz⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact hz
  · intro hz
    exact ⟨b, ⟨ZFSet.mem_sUnion.mp (right_mem_sUnion_pair a b),
      a, ZFSet.mem_sUnion.mp (left_mem_sUnion_pair a b), rfl⟩, hz⟩

/-- `fst₀` preserves membership in any transitive model. -/
theorem fst₀_mem {z : ZFSet.{u}} (hz : z ∈ V) : fst₀ z ∈ V := by
  have hu := sUnion_mem hz
  exact sUnion_mem (sep_mem_of_definable (by zfdef) hu)

/-- `snd₀` preserves membership in any transitive model. -/
theorem snd₀_mem {z : ZFSet.{u}} (hz : z ∈ V) : snd₀ z ∈ V := by
  have hu := sUnion_mem hz
  exact sUnion_mem (sep_mem_of_definable (by zfdef) hu)

/-- Cut a paired condition down to the coordinates in `j`. -/
def cut₀ (j z : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pair (fst₀ z) (restrict (snd₀ z) j)

/-- Cutting a literal pair restricts its second component. -/
@[simp]
theorem cut₀_pair (j a b : ZFSet.{u}) :
    cut₀ j (ZFSet.pair a b) = ZFSet.pair a (restrict b j) := by
  simp [cut₀]

/-- Guide of a paired condition. -/
def guide₀ (C : Plan V true) (z : ZFSet.{u}) : ZFSet.{u} :=
  guide (snd₀ z) C.indices

/-- Guide of a literal pair. -/
@[simp]
theorem guide₀_pair (C : Plan V true) (a b : ZFSet.{u}) :
    guide₀ C (ZFSet.pair a b) = guide b C.indices := by
  simp [guide₀]

/-- Set of paired conditions through stage `i`. -/
def pool₀ (P₀ : ForcingPoset V) (C : Plan V true) (i : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.prod P₀.P (C.pool i)

/-- Validity of a paired condition at stage `i`. -/
def Valid₀ (P₀ : ForcingPoset V) (C : Plan V true) (i z : ZFSet.{u}) : Prop :=
  ∃ p₀ p, z = ZFSet.pair p₀ p ∧ p₀ ∈ P₀.P ∧ C.Valid i p

/-- Membership in `pool₀`. -/
theorem mem_pool₀ : x ∈ pool₀ P₀ C i ↔ Valid₀ P₀ C i x := by
  rw [pool₀, ZFSet.mem_prod, Valid₀]
  constructor
  · rintro ⟨p₀, hp₀, p, hp, he⟩
    exact ⟨p₀, p, he, hp₀, mem_pool.mp hp⟩
  · rintro ⟨p₀, p, he, hp₀, hp⟩
    exact ⟨p₀, hp₀, p, mem_pool.mpr hp, he⟩

/-- A literal pair is valid iff its components are. -/
theorem valid₀_pair_iff :
    Valid₀ P₀ C i (ZFSet.pair p₀ p) ↔ p₀ ∈ P₀.P ∧ C.Valid i p := by
  constructor
  · rintro ⟨q₀, q, he, hq₀, hq⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hq₀, hq⟩
  · rintro ⟨hp₀, hp⟩
    exact ⟨p₀, p, rfl, hp₀, hp⟩

/-- `pool₀` belongs to the ground model. -/
theorem pool₀_mem (P₀ : ForcingPoset V) (C : Plan V true) (hi : i ∈ V) :
    pool₀ P₀ C i ∈ V :=
  prod_mem P₀.P_mem (C.pool_mem hi)

/-- `pool₀` is uniformly definable as a function of the cut. -/
theorem pool₀_def (P₀ : ForcingPoset V) (C : Plan V true) :
    Definable2 V (fun P i ↦ P = pool₀ P₀ C i) := by
  have hP₀ := P₀.P_mem
  have h : Definable2 V (fun P i ↦ ∀ z ∈ V, z ∈ P ↔
      ∃ p₀ ∈ P₀.P, ∃ p ∈ C.pool i, z = ZFSet.pair p₀ p) := by
    zfdef [C.pool_def, C.pool_internal]
  refine h.of_iff fun ρ hρ ↦ ?_
  change _ ↔ ρ 0 = pool₀ P₀ C (ρ 1)
  rw [internal_ext (hρ 0) (pool₀_mem P₀ C (hρ 1))]
  exact forall₂_congr fun _ _ ↦ iff_congr Iff.rfl (by rw [pool₀, ZFSet.mem_prod])

/-- `pool₀` is internal as a function of the cut. -/
theorem pool₀_internal (P₀ : ForcingPoset V) (C : Plan V true) :
    ∀ i ∈ V, pool₀ P₀ C i ∈ V :=
  fun _ hi ↦ pool₀_mem P₀ C hi

/-- The trivial root condition is valid at every stage. -/
theorem one_valid₀ (P₀ : ForcingPoset V) (C : Plan V true) (i : ZFSet.{u}) :
    Valid₀ P₀ C i (ZFSet.pair P₀.one ∅) :=
  ⟨P₀.one, ∅, rfl, P₀.one_mem_P, C.empty_valid i⟩

namespace Valid₀

/-- Valid conditions belong to the ground model. -/
theorem mem (h : Valid₀ P₀ C i x) : x ∈ V := by
  obtain ⟨p₀, p, rfl, hp₀, hp⟩ := h
  exact pair_mem (trans P₀.P_mem hp₀) hp.mem

/-- Enlarging the cut preserves validity. -/
theorem mono (h : Valid₀ P₀ C i x) (hi : i ⊆ j) : Valid₀ P₀ C j x := by
  obtain ⟨p₀, p, rfl, hp₀, hp⟩ := h
  exact ⟨p₀, p, rfl, hp₀, hp.mono hi⟩

/-- Cutting down preserves validity. -/
theorem cut (h : Valid₀ P₀ C i x) (hE : E ∈ V) : Valid₀ P₀ C E (cut₀ E x) := by
  obtain ⟨p₀, p, rfl, hp₀, hp⟩ := h
  exact ⟨p₀, restrict p E, cut₀_pair E p₀ p, hp₀, hp.cut hE⟩

/-- Cutting to a larger ordinal leaves the condition unchanged. -/
theorem cut_eq (h : Valid₀ P₀ C i x) (hi : i ⊆ j) : cut₀ j x = x := by
  obtain ⟨p₀, p, rfl, -, hp⟩ := h
  rw [cut₀_pair, hp.cut_eq hi]

end Valid₀

/-- Extension relation between paired conditions under comparison book `f`. -/
def Extends₀ (P₀ : ForcingPoset V) (f x y : ZFSet.{u}) : Prop :=
  ∃ s ∈ x, ∃ p₀ ∈ s, ∃ t ∈ x, ∃ p ∈ t,
    ∃ s' ∈ y, ∃ q₀ ∈ s', ∃ t' ∈ y, ∃ q ∈ t',
    x = ZFSet.pair p₀ p ∧ y = ZFSet.pair q₀ q ∧
    P₀.Le p₀ q₀ ∧ dom q ⊆ dom p ∧
    ∀ j ∈ dom q, Test f j (ZFSet.pair p₀ (restrict p j)) (apply p j) (apply q j)

/-- Characterization of `Extends₀` on literal pairs. -/
theorem extends₀_pair :
    Extends₀ P₀ f (ZFSet.pair p₀ p) (ZFSet.pair q₀ q) ↔
      P₀.Le p₀ q₀ ∧ dom q ⊆ dom p ∧
      ∀ j ∈ dom q, Test f j (ZFSet.pair p₀ (restrict p j)) (apply p j) (apply q j) := by
  constructor
  · rintro ⟨_, -, a₀, -, _, -, a, -, _, -, b₀, -, _, -, b, -, hx, hy, hle, hd, ht⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hx
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hy
    exact ⟨hle, hd, ht⟩
  · rintro ⟨hle, hd, ht⟩
    obtain ⟨s, hs, hp₀⟩ := ZFSet.mem_sUnion.mp (left_mem_sUnion_pair p₀ p)
    obtain ⟨t, ht', hp⟩ := ZFSet.mem_sUnion.mp (right_mem_sUnion_pair p₀ p)
    obtain ⟨s', hs', hq₀⟩ := ZFSet.mem_sUnion.mp (left_mem_sUnion_pair q₀ q)
    obtain ⟨t', ht'', hq⟩ := ZFSet.mem_sUnion.mp (right_mem_sUnion_pair q₀ q)
    exact ⟨s, hs, p₀, hp₀, t, ht', p, hp, s', hs', q₀, hq₀, t', ht'', q, hq,
      rfl, rfl, hle, hd, ht⟩

/-- `Extends₀` is uniformly definable in the book and the two conditions. -/
theorem extends₀_def (P₀ : ForcingPoset V) : Definable3 V (Extends₀ P₀) := by
  change Definable3 V (fun f x y ↦
    ∃ s ∈ x, ∃ p₀ ∈ s, ∃ t ∈ x, ∃ p ∈ t,
      ∃ s' ∈ y, ∃ q₀ ∈ s', ∃ t' ∈ y, ∃ q ∈ t',
      x = ZFSet.pair p₀ p ∧ y = ZFSet.pair q₀ q ∧
      ZFSet.pair p₀ q₀ ∈ P₀.le ∧ dom q ⊆ dom p ∧
      ∀ j ∈ dom q, ZFSet.pair (ZFSet.pair p₀ (restrict p j))
        (ZFSet.pair (apply p j) (apply q j)) ∈ apply f j)
  have hle := P₀.le_mem
  zfdef [apply_def (V := V), apply_internal (V := V)]

/-- `Extends₀` depends only on the book on the support of the weaker condition. -/
theorem extends₀_congr (h : ∀ j ∈ dom (snd₀ y), apply f j = apply g j) :
    Extends₀ P₀ f x y ↔ Extends₀ P₀ g x y := by
  unfold Extends₀
  refine exists_congr fun _ ↦ and_congr_right fun _ ↦
    exists_congr fun _ ↦ and_congr_right fun _ ↦
    exists_congr fun _ ↦ and_congr_right fun _ ↦
    exists_congr fun _ ↦ and_congr_right fun _ ↦
    exists_congr fun _ ↦ and_congr_right fun _ ↦
    exists_congr fun _ ↦ and_congr_right fun _ ↦
    exists_congr fun _ ↦ and_congr_right fun _ ↦
    exists_congr fun _ ↦ and_congr_right fun _ ↦
    and_congr_right fun _ ↦ and_congr_right fun hy ↦
    and_congr_right fun _ ↦ and_congr_right fun _ ↦
    forall₂_congr fun j hj ↦ test_congr (h j (by simpa [hy] using hj))

/-- Ordinal restriction preserves `Extends₀`. -/
theorem Extends₀.cut (hxy : Extends₀ P₀ f x y) (hx : Valid₀ P₀ C i x)
    (hy : Valid₀ P₀ C i y) (hj : j.IsOrdinal) :
    Extends₀ P₀ f (cut₀ j x) (cut₀ j y) := by
  obtain ⟨p₀, p, rfl, -, hp⟩ := hx
  obtain ⟨q₀, q, rfl, -, hq⟩ := hy
  obtain ⟨hle, hd, ht⟩ := extends₀_pair.mp hxy
  rw [cut₀_pair, cut₀_pair, extends₀_pair, dom_restrict, dom_restrict]
  refine ⟨hle, fun _ h ↦ ZFSet.mem_inter.mpr
    ((ZFSet.mem_inter.mp h).imp_left fun hz ↦ hd hz), ?_⟩
  intro k hk
  obtain ⟨hkq, hkj⟩ := ZFSet.mem_inter.mp hk
  rw [apply_restrict hp.fn (hd hkq) hkj, apply_restrict hq.fn hkq hkj,
    restrict_twice (hj.isTransitive k hkj)]
  exact ht k hkq

/-- The paired comparison relation at cut `i`. -/
def rel₀ (P₀ : ForcingPoset V) (C : Plan V true) (f i : ZFSet.{u}) :=
  ZFSet.pairSep (Extends₀ P₀ f) (pool₀ P₀ C i) (pool₀ P₀ C i)

/-- Membership in `rel₀`. -/
theorem mem_rel₀ :
    ZFSet.pair x y ∈ rel₀ P₀ C f i ↔ Valid₀ P₀ C i x ∧ Valid₀ P₀ C i y ∧ Extends₀ P₀ f x y := by
  rw [rel₀, Filling.pair_mem_pairSep, mem_pool₀, mem_pool₀]

/-- `rel₀` belongs to the ground model. -/
theorem rel₀_mem (P₀ : ForcingPoset V) (C : Plan V true) (hf : f ∈ V) (hi : i ∈ V) :
    rel₀ P₀ C f i ∈ V :=
  pairSep_mem (by zfdef [extends₀_def P₀]) (pool₀_mem P₀ C hi) (pool₀_mem P₀ C hi)

/-- `rel₀` is uniformly definable in the book and the cut. -/
theorem rel₀_def (P₀ : ForcingPoset V) (C : Plan V true) :
    Definable3 V (fun R f i ↦ R = rel₀ P₀ C f i) := by
  have h : Definable3 V (fun R f i ↦ ∀ z ∈ V, z ∈ R ↔
      ∃ x ∈ pool₀ P₀ C i, ∃ y ∈ pool₀ P₀ C i,
        z = ZFSet.pair x y ∧ Extends₀ P₀ f x y) := by
    zfdef [pool₀_def P₀ C, pool₀_internal P₀ C, extends₀_def P₀]
  refine h.of_iff fun ρ hρ ↦ ?_
  change _ ↔ ρ 0 = rel₀ P₀ C (ρ 1) (ρ 2)
  rw [internal_ext (hρ 0) (rel₀_mem P₀ C (hρ 1) (hρ 2))]
  exact forall₂_congr fun _ _ ↦ iff_congr Iff.rfl (by rw [rel₀, ZFSet.mem_pairSep])

/-- `rel₀` is internal as a function of the book and the cut. -/
theorem rel₀_internal (P₀ : ForcingPoset V) (C : Plan V true) :
    ∀ f ∈ V, ∀ i ∈ V, rel₀ P₀ C f i ∈ V :=
  fun _ hf _ hi ↦ rel₀_mem P₀ C hf hi

/-- Books agreeing below `i` yield the same relation `rel₀`. -/
theorem rel₀_congr (P₀ : ForcingPoset V) (C : Plan V true)
    (h : ∀ j ∈ i, apply f j = apply g j) : rel₀ P₀ C f i = rel₀ P₀ C g i := by
  ext z
  rw [rel₀, rel₀, ZFSet.mem_pairSep, ZFSet.mem_pairSep]
  refine exists_congr fun _ ↦ and_congr_right fun _ ↦ exists_congr fun _ ↦
    and_congr_right fun hy ↦ and_congr_right fun _ ↦ ?_
  obtain ⟨-, q, rfl, -, hq⟩ := mem_pool₀.mp hy
  exact extends₀_congr fun j hj ↦ h j (hq.bound (by simpa using hj))

/-- Local properties of the comparisons at coordinate `j`, including uniform mixing. -/
structure Law₀ (P₀ : ForcingPoset V) (C : Plan V true) (f j : ZFSet.{u}) : Prop where
  /-- Reflexivity of entry comparisons. -/
  refl : ∀ ⦃u e⦄, Valid₀ P₀ C j u → e ∈ entries V true → Test f j u e e
  /-- Transitivity of entry comparisons. -/
  trans : ∀ ⦃u e e' e''⦄, Valid₀ P₀ C j u → e ∈ entries V true → e' ∈ entries V true →
    e'' ∈ entries V true → Test f j u e e' → Test f j u e' e'' → Test f j u e e''
  /-- Monotonicity under strengthening the prefix condition. -/
  mono : ∀ ⦃u v e e'⦄, Valid₀ P₀ C j u → Valid₀ P₀ C j v → Extends₀ P₀ f u v →
    e ∈ entries V true → e' ∈ entries V true → Test f j v e e' → Test f j u e e'
  /-- Uniform meets at any fixed guide letter. -/
  meet : ∀ ⦃n ξ η⦄, n ∈ C.indices → ξ ∈ aleph1In V → η ∈ aleph1In V →
    ∃ ζ ∈ aleph1In V, ∀ u ∈ pool₀ P₀ C j,
      Test f j u (ZFSet.pair n ζ) (ZFSet.pair n ξ) ∧
      Test f j u (ZFSet.pair n ζ) (ZFSet.pair n η)
  /-- Uniform mixing of tags over an internal antichain in the prefix order. -/
  mix : ∀ ⦃n A g⦄, n ∈ C.indices → A ∈ V → A ⊆ pool₀ P₀ C j →
    (∀ u ∈ A, ∀ v ∈ A, u ≠ v →
      ¬ ∃ w ∈ pool₀ P₀ C j, Extends₀ P₀ f w u ∧ Extends₀ P₀ f w v) →
    g ∈ V → ZFSet.IsFunc A (aleph1In V) g →
    ∃ ζ ∈ aleph1In V, ∀ u ∈ A,
      Test f j u (ZFSet.pair n ζ) (ZFSet.pair n (apply g u)) ∧
      Test f j u (ZFSet.pair n (apply g u)) (ZFSet.pair n ζ)

/-- Local laws depend only on the book through coordinate `j`, inclusive. -/
theorem Law₀.congr (L : Law₀ P₀ C f j) (he : apply f j = apply g j)
    (h : ∀ k ∈ j, apply f k = apply g k) : Law₀ P₀ C g j := by
  have hext {u v : ZFSet.{u}} (hv : Valid₀ P₀ C j v) : Extends₀ P₀ f u v ↔ Extends₀ P₀ g u v := by
    obtain ⟨-, q, rfl, -, hq⟩ := hv
    exact extends₀_congr fun k hk ↦ h k (hq.bound (by simpa using hk))
  refine ⟨fun _ _ hu ha ↦ (test_congr he).mp (L.refl hu ha), ?_, ?_, ?_, ?_⟩
  · exact fun _ _ _ _ hu ha hb hc hab hbc ↦ (test_congr he).mp
      (L.trans hu ha hb hc ((test_congr he).mpr hab) ((test_congr he).mpr hbc))
  · intro u v a b hu hv huv ha hb hab
    exact (test_congr he).mp (L.mono hu hv ((hext hv).mpr huv) ha hb ((test_congr he).mpr hab))
  · intro n ξ η hn hξ hη
    obtain ⟨ζ, hζ, hm⟩ := L.meet hn hξ hη
    exact ⟨ζ, hζ, fun u hu ↦ ⟨(test_congr he).mp (hm u hu).1, (test_congr he).mp (hm u hu).2⟩⟩
  · intro n A g' hn hA hsub hanti hg hfn
    have hanti' : ∀ u ∈ A, ∀ v ∈ A, u ≠ v →
        ¬ ∃ w ∈ pool₀ P₀ C j, Extends₀ P₀ f w u ∧ Extends₀ P₀ f w v := by
      intro u hu v hv hne ⟨w, hw, hwu, hwv⟩
      exact hanti u hu v hv hne ⟨w, hw, (hext (mem_pool₀.mp (hsub hu))).mp hwu,
        (hext (mem_pool₀.mp (hsub hv))).mp hwv⟩
    obtain ⟨ζ, hζ, hm⟩ := L.mix hn hA hsub hanti' hg hfn
    exact ⟨ζ, hζ, fun u hu ↦ ⟨(test_congr he).mp (hm u hu).1, (test_congr he).mp (hm u hu).2⟩⟩

/-- A valid comparison book for a guided iteration over `P₀` up to cut `i`. -/
structure Iter₀ (P₀ : ForcingPoset V) (C : Plan V true) (f i : ZFSet.{u}) : Prop where
  /-- The cut belongs to the ground model. -/
  mem : i ∈ V
  /-- The cut is an ordinal. -/
  ord : i.IsOrdinal
  /-- The cut is bounded by the iteration length. -/
  sub : i ⊆ C.κ
  /-- The comparison book belongs to the ground model. -/
  book : f ∈ V
  /-- The comparison book is a function. -/
  fn : IsFunction f
  /-- The cut is contained in the domain of the book. -/
  domain : i ⊆ dom f
  /-- Local laws hold at every coordinate below `i`. -/
  laws : ∀ j ∈ i, Law₀ P₀ C f j

namespace Iter₀

variable (I : Iter₀ P₀ C f i)
include I

/-- Restrict an iteration to a smaller ordinal cut. -/
theorem initial (hj : j ∈ V) (ho : j.IsOrdinal) (h : j ⊆ i) : Iter₀ P₀ C f j :=
  ⟨hj, ho, fun _ hx ↦ I.sub (h hx), I.book, I.fn, fun _ hx ↦ I.domain (h hx),
    fun _ hx ↦ I.laws _ (h hx)⟩

/-- The prefix iteration at a coordinate below `i`. -/
theorem stage (j : ZFSet.{u}) (hj : j ∈ i) : Iter₀ P₀ C f j :=
  I.initial (trans I.mem hj) (I.ord.mem hj) (I.ord.isTransitive j hj)

/-- Restricting the book to `i` preserves all local laws. -/
theorem truncate : Iter₀ P₀ C (restrict f i) i := by
  refine ⟨I.mem, I.ord, I.sub, restrict_mem I.book I.mem, isFunction_restrict I.fn, ?_, ?_⟩
  · rw [dom_restrict]
    exact fun _ hj ↦ ZFSet.mem_inter.mpr ⟨I.domain hj, hj⟩
  · intro j hj
    have he : ∀ k ∈ i, apply f k = apply (restrict f i) k :=
      fun _ hx ↦ (apply_restrict I.fn (I.domain hx) hx).symm
    exact (I.laws j hj).congr (he j hj) fun k hk ↦ he k (I.ord.isTransitive j hj hk)

/-- Strengthening the root condition and enlarging the tail graph gives an extension. -/
theorem extends₀_of_subset (hp₀ : p₀ ∈ P₀.P) (_hq₀ : q₀ ∈ P₀.P) (hp : C.Valid i p)
    (hq : C.Valid i q) (hle : P₀.Le p₀ q₀) (h : q ⊆ p) :
    Extends₀ P₀ f (ZFSet.pair p₀ p) (ZFSet.pair q₀ q) := by
  refine extends₀_pair.mpr ⟨hle, fun _ hx ↦ mem_dom.mpr ⟨_, h (mem_dom.mp hx).choose_spec⟩, ?_⟩
  intro j hj
  rw [apply_eq_of_mem hp.fn (h (pair_apply_mem hq.fn hj))]
  exact (I.laws j (hq.bound hj)).refl
    ⟨p₀, restrict p j, rfl, hp₀, hp.cut (trans I.mem (hq.bound hj))⟩ (hq.entry hj)

/-- Transitivity of `Extends₀` for valid conditions. -/
theorem extends₀_trans {z : ZFSet.{u}} (hx : Valid₀ P₀ C i x) (hy : Valid₀ P₀ C i y)
    (hz : Valid₀ P₀ C i z) (hxy : Extends₀ P₀ f x y) (hyz : Extends₀ P₀ f y z) :
    Extends₀ P₀ f x z := by
  obtain ⟨p₀, p, rfl, hp₀, hp⟩ := hx
  obtain ⟨q₀, q, rfl, hq₀, hq⟩ := hy
  obtain ⟨r₀, r, rfl, hr₀, hr⟩ := hz
  obtain ⟨h₁, hd₁, ht₁⟩ := extends₀_pair.mp hxy
  obtain ⟨h₂, hd₂, ht₂⟩ := extends₀_pair.mp hyz
  refine extends₀_pair.mpr ⟨P₀.le_trans h₁ h₂, fun _ hk ↦ hd₁ (hd₂ hk), ?_⟩
  intro j hj
  have L := I.laws j (hr.bound hj)
  have hjV := trans I.mem (hr.bound hj)
  have hqj := hd₂ hj
  have hpj := hd₁ hqj
  have hu : Valid₀ P₀ C j (ZFSet.pair p₀ (restrict p j)) := ⟨p₀, _, rfl, hp₀, hp.cut hjV⟩
  have hv : Valid₀ P₀ C j (ZFSet.pair q₀ (restrict q j)) := ⟨q₀, _, rfl, hq₀, hq.cut hjV⟩
  have hcut : Extends₀ P₀ f (ZFSet.pair p₀ (restrict p j)) (ZFSet.pair q₀ (restrict q j)) := by
    have := hxy.cut ⟨p₀, p, rfl, hp₀, hp⟩ ⟨q₀, q, rfl, hq₀, hq⟩ (I.ord.mem (hr.bound hj))
    simpa only [cut₀_pair] using this
  have hcomp := L.mono hu hv hcut (hq.entry hqj) (hr.entry hj) (ht₂ j hj)
  exact L.trans hu (hp.entry hpj) (hq.entry hqj) (hr.entry hj) (ht₁ j hqj) hcomp

/-- The forcing poset of the guided iteration at cut `i`. -/
def poset : ForcingPoset V where
  P := pool₀ P₀ C i
  le := rel₀ P₀ C f i
  one := ZFSet.pair P₀.one ∅
  P_mem := pool₀_mem P₀ C I.mem
  le_mem := rel₀_mem P₀ C I.book I.mem
  one_mem := pair_mem P₀.one_mem (empty_mem _)
  one_mem_P := mem_pool₀.mpr (one_valid₀ P₀ C i)
  le_subset := Filling.pairSep_subset
  le_refl := by
    intro x hx
    obtain ⟨p₀, p, rfl, hp₀, hp⟩ := mem_pool₀.mp hx
    exact mem_rel₀.mpr ⟨⟨p₀, p, rfl, hp₀, hp⟩, ⟨p₀, p, rfl, hp₀, hp⟩,
      I.extends₀_of_subset hp₀ hp₀ hp hp (P₀.le_refl p₀ hp₀) fun _ h ↦ h⟩
  le_trans := by
    intro x y z hxy hyz
    obtain ⟨hx, hy, h⟩ := mem_rel₀.mp hxy
    obtain ⟨-, hz, h'⟩ := mem_rel₀.mp hyz
    exact mem_rel₀.mpr ⟨hx, hz, I.extends₀_trans hx hy hz h h'⟩
  le_one := by
    intro x hx
    obtain ⟨p₀, p, rfl, hp₀, hp⟩ := mem_pool₀.mp hx
    exact mem_rel₀.mpr ⟨⟨p₀, p, rfl, hp₀, hp⟩, one_valid₀ P₀ C i,
      I.extends₀_of_subset hp₀ P₀.one_mem_P hp (C.empty_valid i) (P₀.le_one p₀ hp₀)
        (ZFSet.empty_subset p)⟩

/-- Membership in `I.poset`. -/
theorem mem_iff : x ∈ I.poset.P ↔ Valid₀ P₀ C i x := mem_pool₀

/-- Order relation in `I.poset`. -/
theorem le_iff : I.poset.Le x y ↔ Valid₀ P₀ C i x ∧ Valid₀ P₀ C i y ∧ Extends₀ P₀ f x y :=
  mem_rel₀

/-- Order relation on valid conditions. -/
theorem le_iff_extends₀ (hx : Valid₀ P₀ C i x) (hy : Valid₀ P₀ C i y) :
    I.poset.Le x y ↔ Extends₀ P₀ f x y :=
  ⟨fun h ↦ (I.le_iff.mp h).2.2, fun h ↦ I.le_iff.mpr ⟨hx, hy, h⟩⟩

/-- Order relation on literal pairs. -/
theorem le_pair_iff :
    I.poset.Le (ZFSet.pair p₀ p) (ZFSet.pair q₀ q) ↔
      p₀ ∈ P₀.P ∧ C.Valid i p ∧ q₀ ∈ P₀.P ∧ C.Valid i q ∧
      P₀.Le p₀ q₀ ∧ dom q ⊆ dom p ∧
      ∀ j ∈ dom q, Test f j (ZFSet.pair p₀ (restrict p j)) (apply p j) (apply q j) := by
  rw [I.le_iff, valid₀_pair_iff, valid₀_pair_iff, extends₀_pair]
  tauto

/-- Enlarging the tail graph while strengthening the root strengthens the condition. -/
theorem le_of_subset (hp₀ : p₀ ∈ P₀.P) (hq₀ : q₀ ∈ P₀.P) (hp : C.Valid i p)
    (hq : C.Valid i q) (hle : P₀.Le p₀ q₀) (h : q ⊆ p) :
    I.poset.Le (ZFSet.pair p₀ p) (ZFSet.pair q₀ q) :=
  I.le_iff.mpr ⟨⟨p₀, p, rfl, hp₀, hp⟩, ⟨q₀, q, rfl, hq₀, hq⟩,
    I.extends₀_of_subset hp₀ hq₀ hp hq hle h⟩

/-- Restricting the book does not change the poset. -/
theorem poset_truncate : I.truncate.poset = I.poset := by
  have h := rel₀_congr P₀ C fun j hj ↦ apply_restrict I.fn (I.domain hj) hj
  unfold poset
  congr 1

/-- Lifting an order comparison from a smaller cut. -/
theorem lift_le (J : Iter₀ P₀ C f j) (h : j ⊆ i) (hxy : J.poset.Le x y) : I.poset.Le x y := by
  obtain ⟨hx, hy, he⟩ := J.le_iff.mp hxy
  exact I.le_iff.mpr ⟨hx.mono h, hy.mono h, he⟩

/-- Cutting down preserves order comparisons. -/
theorem cut_le (J : Iter₀ P₀ C f j) (hxy : I.poset.Le x y) :
    J.poset.Le (cut₀ j x) (cut₀ j y) := by
  obtain ⟨hx, hy, he⟩ := I.le_iff.mp hxy
  exact J.le_iff.mpr ⟨hx.cut J.mem, hy.cut J.mem, he.cut hx hy J.ord⟩

/-- Every condition extends its cut. -/
theorem le_cut (J : Iter₀ P₀ C f j) (h : j ⊆ i) (hx : Valid₀ P₀ C i x) :
    I.poset.Le x (cut₀ j x) := by
  obtain ⟨p₀, p, rfl, hp₀, hp⟩ := hx
  rw [cut₀_pair]
  exact I.le_of_subset hp₀ hp₀ hp ((hp.cut J.mem).mono h) (P₀.le_refl p₀ hp₀)
    fun _ hz ↦ (mem_restrict.mp hz).1

/-- A prefix comparison suffices when the old tail is retained. -/
theorem le_of_cut (J : Iter₀ P₀ C f j) (hp₀ : p₀ ∈ P₀.P) (hq₀ : q₀ ∈ P₀.P)
    (hp : C.Valid i p) (hq : C.Valid i q)
    (hl : J.poset.Le (ZFSet.pair p₀ (restrict p j)) (ZFSet.pair q₀ (restrict q j)))
    (ht : restrict q (i \ j) ⊆ p) :
    I.poset.Le (ZFSet.pair p₀ p) (ZFSet.pair q₀ q) := by
  obtain ⟨-, -, -, -, hle, hd, hc⟩ := J.le_pair_iff.mp hl
  have ht' (k : ZFSet.{u}) (hk : k ∈ dom q) (hj : k ∉ j) : ZFSet.pair k (apply q k) ∈ p :=
    ht (pair_mem_restrict.mpr ⟨pair_apply_mem hq.fn hk, ZFSet.mem_sdiff.mpr ⟨hq.bound hk, hj⟩⟩)
  have hdom : dom q ⊆ dom p := by
    intro k hk
    by_cases hj : k ∈ j
    · have hkj := hd (by rw [dom_restrict]; exact ZFSet.mem_inter.mpr ⟨hk, hj⟩)
      rw [dom_restrict] at hkj
      exact (ZFSet.mem_inter.mp hkj).1
    exact mem_dom.mpr ⟨_, ht' k hk hj⟩
  refine I.le_pair_iff.mpr ⟨hp₀, hp, hq₀, hq, hle, hdom, ?_⟩
  intro k hk
  by_cases hj : k ∈ j
  · have := hc k (by rw [dom_restrict]; exact ZFSet.mem_inter.mpr ⟨hk, hj⟩)
    rw [apply_restrict hp.fn (hdom hk) hj, apply_restrict hq.fn hk hj,
      restrict_twice (J.ord.isTransitive k hj)] at this
    exact this
  rw [apply_eq_of_mem hp.fn (ht' k hk hj)]
  exact (I.laws k (hq.bound hk)).refl
    ⟨p₀, restrict p k, rfl, hp₀, hp.cut (trans I.mem (hq.bound hk))⟩ (hq.entry hk)

/-- Splicing in a stronger prefix yields a stronger condition. -/
theorem splice₀_le (J : Iter₀ P₀ C f j) (h : j ⊆ i) (hp₀ : p₀ ∈ P₀.P) (hp : C.Valid i p)
    (hl : J.poset.Le (ZFSet.pair q₀ q) (ZFSet.pair p₀ (restrict p j))) :
    I.poset.Le (ZFSet.pair q₀ (splice i j p q)) (ZFSet.pair p₀ p) := by
  obtain ⟨hq₀, hq, -, -, -, -, -⟩ := J.le_pair_iff.mp hl
  exact I.le_of_cut J hq₀ hp₀ (hp.splice hq I.mem J.mem h) hp
    (by rw [splice_cut hq]; exact hl) fun _ hx ↦ ZFSet.mem_union.mpr (.inr hx)

/-- Any stronger prefix is compatible with the original condition. -/
theorem restriction_compat (J : Iter₀ P₀ C f j) (h : j ⊆ i) (hx : Valid₀ P₀ C i x)
    (hl : J.poset.Le y (cut₀ j x)) : I.poset.Compat y x := by
  obtain ⟨p₀, p, rfl, hp₀, hp⟩ := hx
  obtain ⟨q₀, q, rfl, hq₀, hq⟩ := J.mem_iff.mp hl.mem_left
  rw [cut₀_pair] at hl
  have hr := hp.splice hq I.mem J.mem h
  refine ⟨ZFSet.pair q₀ (splice i j p q), I.mem_iff.mpr ⟨q₀, _, rfl, hq₀, hr⟩,
    I.le_of_subset hq₀ hq₀ hr (hq.mono h) (P₀.le_refl q₀ hq₀)
      (fun _ hz ↦ ZFSet.mem_union.mpr (.inl hz)),
    I.splice₀_le J h hp₀ hp hl⟩

end Iter₀

end TopologyByExample.Forcing.Boolean.GuidedIter
