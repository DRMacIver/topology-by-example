/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.QSetIteration.SeparatingPoset
public import TopologyByExample.Forcing.Square.Bound
import TopologyByExample.Forcing.CanjarIteration.Stage
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Combinatorics.RelationCopies

/-!
# The order at a promise stage

For the selection argument in A. Dow, *Compact C-closed spaces need not be sequential*,
a condition records a finite set of exits and a finite set of tests. It may add a new
exit if the exit passes every old test. The enumeration is chosen independently of the
test relation, which may be computed in a later model.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Dow.Promise

open TopologyByExample.Forcing TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {O d e L R p q r s t H J : ZFSet.{u}}

/-- The codes enumerate all pairs of finite stems and finite sets of tests.
The first code denotes the weakest condition. -/
structure Codes (V : Set ZFSet.{u}) [TransitiveModel V] (O d e : ZFSet.{u}) : Prop where
  mem : e ∈ V
  onto : IsSurjection O (ZFSet.prod (finSubsetsIn V d) (finSubsetsIn V O)) e
  zero : ZFSet.pair ∅ (ZFSet.pair ∅ ∅) ∈ e

/-- Choose the codes in the ground model. -/
theorem exists_codes (hd : d ∈ aleph1In V) : ∃ e, Codes V (aleph1In V) d e := by
  have ho : aleph1In V ∈ V := aleph1In_mem
  have hm := trans ho hd
  have h1 := finSubsetsIn_mem hm
  have h2 := finSubsetsIn_mem ho
  have h3 := prod_mem h1 h2
  have h4 := hasInjectionIn_finSubsetsIn hm ho isCardinalIn_aleph1In
    omega_subset_aleph1In (hasInjectionIn_of_subset hm (isOrdinal_aleph1In.isTransitive _ hd))
  have h5 := hasInjectionIn_finSubsetsIn ho ho isCardinalIn_aleph1In
    omega_subset_aleph1In (hasInjectionIn_refl ho)
  have hi := hasInjectionIn_trans h3 (prod_mem ho ho) ho
    (hasInjectionIn_prod_map h1 h2 ho ho h4 h5)
    (hasInjectionIn_card_prod_self ho isCardinalIn_aleph1In omega_subset_aleph1In)
  have hz := ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSubsetsIn (M := V) hm, empty_mem_finSubsetsIn ho⟩
  obtain ⟨e, he, hf, hs, h0⟩ := exists_pointed_surjection ho h3
    (omega_subset_aleph1In ZFSet.omega_zero) hz (hasSurjectionIn_of_hasInjectionIn h3 ho hz hi)
  exact ⟨e, he, ⟨hf, hs⟩, h0⟩

/-- The same enumeration still works in a larger transitive model. -/
theorem Codes.lift {W : Set ZFSet.{u}} [TransitiveModel W] (h : Codes V O d e)
    (ho : O ∈ V) (hd : d ∈ V) (hs : V ⊆ W) : Codes W O d e := by
  have he (a : ZFSet.{u}) (ha : a ∈ V) : finSubsetsIn W a = finSubsetsIn V a := by
    ext x
    rw [mem_finSubsetsIn_iff (hs ha), mem_finSubsetsIn_iff ha]
  exact ⟨hs h.mem, by rw [he _ hd, he _ ho]; exact h.onto, h.zero⟩

/-- The code at the given ordinal denotes the indicated pair. -/
def At (e p s H : ZFSet.{u}) : Prop := ZFSet.pair p (ZFSet.pair s H) ∈ e

/-- Every code has a decoding. -/
theorem Codes.decode (h : Codes V O d e) (hp : p ∈ O) :
    ∃ s ∈ finSubsetsIn V d, ∃ H ∈ finSubsetsIn V O, At e p s H := by
  obtain ⟨a, ha, -⟩ := h.onto.1.2 p hp
  obtain ⟨s, hs, H, hH, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (h.onto.1.1 ha)).2
  exact ⟨s, hs, H, hH, ha⟩

/-- A decoded condition has a finite stem and a finite set of tests. -/
theorem Codes.parts (h : Codes V O d e) (hp : At e p s H) :
    s ∈ finSubsetsIn V d ∧ H ∈ finSubsetsIn V O :=
  ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (h.onto.1.1 hp)).2

/-- Every possible pair has a code. -/
theorem Codes.code (h : Codes V O d e) (hs : s ∈ finSubsetsIn V d) (hH : H ∈ finSubsetsIn V O) :
    ∃ p ∈ O, At e p s H :=
  h.onto.2 _ (ZFSet.pair_mem_prod.mpr ⟨hs, hH⟩)

/-- Decoding is single valued. -/
theorem Codes.unique (h : Codes V O d e) (hp : At e p s H) (hp' : At e p t J) :
    s = t ∧ H = J :=
  ZFSet.pair_inj.mp ((isFunction_of_isFunc h.onto.1).2 _ _ _ hp hp')

/-- New exits in the stronger condition satisfy all tests of the weaker one. -/
def Extends (R s H t J : ZFSet.{u}) : Prop :=
  t ⊆ s ∧ J ⊆ H ∧ ∀ i ∈ s, i ∉ t → ∀ j ∈ J, ZFSet.pair i j ∈ R

/-- Transitivity of the promise order. -/
theorem Extends.trans {w K : ZFSet.{u}} (h : Extends R s H t J) (g : Extends R t J w K) :
    Extends R s H w K := by
  refine ⟨fun _ hi ↦ h.1 (g.1 hi), fun _ hj ↦ h.2.1 (g.2.1 hj), fun i hi hn j hj ↦ ?_⟩
  by_cases ht : i ∈ t
  · exact g.2.2 i ht hn j hj
  · exact h.2.2 i hi ht j (g.2.1 hj)

/-- Interpretation of a relation on the ordinal codes. -/
def Order (e L R : ZFSet.{u}) : Prop :=
  ∀ ⦃p s H q t J⦄, At e p s H → At e q t J → (ZFSet.pair p q ∈ L ↔ Extends R s H t J)

/-- The relation satisfies the three order laws required at an iteration stage. -/
theorem order_laws (h : Codes V O d e) (hl : Order e L R) :
    (∀ p ∈ O, ZFSet.pair p p ∈ L) ∧ (∀ p ∈ O, ZFSet.pair p ∅ ∈ L) ∧
    ∀ p ∈ O, ∀ q ∈ O, ∀ r ∈ O, ZFSet.pair p q ∈ L → ZFSet.pair q r ∈ L →
      ZFSet.pair p r ∈ L := by
  refine ⟨fun p hp ↦ ?_, fun p hp ↦ ?_, fun p hp q hq r hr h1 h2 ↦ ?_⟩
  · obtain ⟨_, -, _, -, ha⟩ := h.decode hp
    exact (hl ha ha).mpr ⟨fun _ a ↦ a, fun _ a ↦ a, fun _ a b ↦ (b a).elim⟩
  · obtain ⟨_, -, _, -, ha⟩ := h.decode hp
    exact (hl ha h.zero).mpr ⟨ZFSet.empty_subset _, ZFSet.empty_subset _,
      fun _ _ _ j hj ↦ (ZFSet.notMem_empty j hj).elim⟩
  · obtain ⟨_, -, _, -, ha⟩ := h.decode hp
    obtain ⟨_, -, _, -, hb⟩ := h.decode hq
    obtain ⟨_, -, _, -, hc⟩ := h.decode hr
    exact (hl ha hc).mpr (((hl ha hb).mp h1).trans ((hl hb hc).mp h2))


/-- Equal stems admit a common extension, obtained by taking all the tests. -/
theorem compatible (h : Codes V O d e) (ho : O ∈ V) (hl : Order e L R)
    (hp : At e p s H) (hq : At e q s J) :
    ∃ r ∈ O, ZFSet.pair r p ∈ L ∧ ZFSet.pair r q ∈ L := by
  obtain ⟨hH, fH⟩ := (mem_finSubsetsIn_iff ho).mp (h.parts hp).2
  obtain ⟨hJ, fJ⟩ := (mem_finSubsetsIn_iff ho).mp (h.parts hq).2
  have hu : H ∪ J ∈ finSubsetsIn V O :=
    (mem_finSubsetsIn_iff ho).mpr ⟨fun _ hi ↦ (ZFSet.mem_union.mp hi).elim (hH ·) (hJ ·),
      finite_union fH fJ⟩
  obtain ⟨r, hr, ha⟩ := h.code (h.parts hp).1 hu
  exact ⟨r, hr, (hl ha hp).mpr ⟨fun _ a ↦ a, fun _ a ↦ ZFSet.mem_union.mpr (.inl a),
    fun _ a b ↦ (b a).elim⟩, (hl ha hq).mpr ⟨fun _ a ↦ a, fun _ a ↦ ZFSet.mem_union.mpr (.inr a),
    fun _ a b ↦ (b a).elim⟩⟩

/-- Antichains inject into the countable set of finite stems in the model in
which the computed order is used. -/
theorem ccc (Q : ForcingPoset V) (h : Codes V Q.P d e) (hc : IsCountableIn V d)
    (hd : d ∈ V) (hl : Order e Q.le R) : HasCCC V Q := by
  intro A hA ha
  have hs := finSubsetsIn_mem hd
  have ht := finSubsetsIn_mem Q.P_mem
  have he := h.mem
  let f := ZFSet.pairSep (fun p s ↦ ∃ H ∈ finSubsetsIn V Q.P, At e p s H)
    A (finSubsetsIn V d)
  have hf : f ∈ V := pairSep_mem (by unfold At; zfdef) hA hs
  have hm {p s : ZFSet.{u}} (hp : p ∈ A) :
      ZFSet.pair p s ∈ f ↔ ∃ H, At e p s H := by
    constructor
    · intro hps
      obtain ⟨_, -, _, -, eq, H, -, hH⟩ := ZFSet.mem_pairSep.mp hps
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp eq
      exact ⟨H, hH⟩
    · rintro ⟨H, hH⟩
      exact ZFSet.mem_pairSep.mpr ⟨p, hp, s, (h.parts hH).1, rfl, H, (h.parts hH).2, hH⟩
  refine isCountableIn_of_hasInjectionIn hA hs ⟨f, hf, ⟨?_, ?_⟩, ?_⟩
    (isCountableIn_finSubsetsIn hd hc)
  · intro z hz
    obtain ⟨p, hp, s, h', rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hp, h'⟩
  · intro p hp
    obtain ⟨s, -, H, -, hH⟩ := h.decode (ha.1 hp)
    refine ⟨s, (hm hp).mpr ⟨H, hH⟩, fun t hpt ↦ ?_⟩
    obtain ⟨_, ht'⟩ := (hm hp).mp hpt
    exact (h.unique ht' hH).1
  · intro p hp q hq s _ hps hqs
    obtain ⟨_, h1⟩ := (hm hp).mp hps
    obtain ⟨_, h2⟩ := (hm hq).mp hqs
    exact Classical.byContradiction fun hne ↦ ha.2 p hp q hq hne (compatible h Q.P_mem hl h1 h2)

end TopologyByExample.OpenProblems.Resolved.Dow.Promise
