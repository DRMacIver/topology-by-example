/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.QSetIteration.Stage
public import TopologyByExample.Forcing.Square.Bound
import TopologyByExample.Forcing.CanjarIteration.Stage
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Combinatorics.RelationCopies

/-!
# The order at a split

The splitting stages in the list presentation of A. Dow's *Compact C-closed spaces
need not be sequential* can all use the same order. Work with finite lists of natural
numbers, to be decoded into tests and output bits according to the height of the split.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Dow.Split

open TopologyByExample.Forcing TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {B : Book M}
  {e O L p q α β : ZFSet.{u}}

/-- The natural numbers code tests, and the countable ordinals code lists. -/
structure Codes (O e : ZFSet.{u}) : Prop where
  onto : IsSurjection O (finSeqs ZFSet.omega) e
  zero : ZFSet.pair ∅ ∅ ∈ e

/-- A single enumeration for all splitting stages. -/
theorem exists_codes (V : Set ZFSet.{u}) [TransitiveModel V] :
    ∃ e ∈ V, Codes (aleph1In V) e := by
  have hs := finSeqs_mem_of_mem (M := V) omega_mem
  obtain ⟨e, he, hf, hsurj, h0⟩ := exists_pointed_surjection aleph1In_mem hs
    (omega_subset_aleph1In ZFSet.omega_zero) empty_mem_finSeqs_omega
    (hasSurjectionIn_of_hasInjectionIn hs aleph1In_mem empty_mem_finSeqs_omega
      (hasInjectionIn_trans hs omega_mem aleph1In_mem isCountableIn_finSeqs_omega
        (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)))
  exact ⟨e, he, ⟨hf, hsurj⟩, h0⟩

/-- End extension as a bounded predicate on codes. -/
def Longer (e p q : ZFSet.{u}) : Prop :=
  ∃ s ∈ ran e, ∃ t ∈ ran e, ZFSet.pair p s ∈ e ∧ ZFSet.pair q t ∈ e ∧ t ⊆ s

/-- Bounded formula for the split order. -/
theorem delta_longer (e p q : ℕ) : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
    Longer (ρ e) (ρ p) (ρ q) :=
  PureDelta0.bex_ran e (PureDelta0.bex_ran (e+1)
    ((PureDelta0.pair_mem (p+2) 1 (e+2)).and
      ((PureDelta0.pair_mem (q+2) 0 (e+2)).and (PureDelta0.subset 0 1))))

/-- The relation on codes is the end-extension order of the decoded lists. -/
theorem longer_iff (h : Codes O e) (hp : p ∈ O) (hq : q ∈ O) :
    Longer e p q ↔ apply e q ⊆ apply e p := by
  have hf := isFunction_of_isFunc h.onto.1
  have hd := dom_eq_of_isFunc h.onto.1
  constructor
  · rintro ⟨s, -, t, -, hs, ht, hst⟩
    rw [apply_eq_of_mem hf hs, apply_eq_of_mem hf ht]
    exact hst
  · intro hs
    have h1 := pair_apply_mem hf (hd.symm ▸ hp)
    have h2 := pair_apply_mem hf (hd.symm ▸ hq)
    exact ⟨_, mem_ran.mpr ⟨_, h1⟩, _, mem_ran.mpr ⟨_, h2⟩, h1, h2, hs⟩

/-- The given book uses the fixed split relation at this coordinate. -/
def Uses (B : Book M) (hβ : β ∈ aleph2In M.carrier) (e : ZFSet.{u}) : Prop :=
  ∀ K, IsGeneric (B.poset (B.index_lt hβ)) K → ∀ p ∈ aleph1In M.carrier,
    ∀ q ∈ aleph1In M.carrier, ZFSet.pair p q ∈ B.rel hβ K ↔ apply e q ⊆ apply e p

/-- The codes on an antichain decode to distinct lists. -/
theorem ccc (Q : ForcingPoset V) (h : Codes Q.P e) (he : e ∈ V)
    (hl : ∀ p ∈ Q.P, ∀ q ∈ Q.P, ZFSet.pair p q ∈ Q.le ↔ apply e q ⊆ apply e p) :
    HasCCC V Q := by
  intro A hA ha
  have hs := finSeqs_mem_of_mem (M := V) omega_mem
  have hf := isFunction_of_isFunc h.onto.1
  refine isCountableIn_of_hasInjectionIn hA hs ⟨restrict e A, restrict_mem he hA, ⟨?_, ?_⟩, ?_⟩
    isCountableIn_finSeqs_omega
  · intro z hz
    obtain ⟨hz', p, hp, s, rfl⟩ := mem_restrict.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hp, (ZFSet.pair_mem_prod.mp (h.onto.1.1 hz')).2⟩
  · intro p hp
    obtain ⟨s, hps, hunique⟩ := h.onto.1.2 p (ha.1 hp)
    exact ⟨s, pair_mem_restrict.mpr ⟨hps, hp⟩, fun t ht ↦ hunique t (pair_mem_restrict.mp ht).1⟩
  · intro p hp q hq s _ hps hqs
    by_contra hn
    refine ha.2 p hp q hq hn ⟨p, ha.1 hp, Q.le_refl p (ha.1 hp), (hl p (ha.1 hp) q
      (ha.1 hq)).mpr ?_⟩
    rw [apply_eq_of_mem hf (pair_mem_restrict.mp hps).1,
      apply_eq_of_mem hf (pair_mem_restrict.mp hqs).1]

/-- A split coordinate is active in the iteration. -/
theorem good {hβ : β ∈ aleph2In M.carrier} (h : Codes (aleph1In M.carrier) e)
    (he : e ∈ M.carrier) (hl : Uses B hβ e) : B.Good β := by
  let hi := B.index_lt hβ
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  have hpre : FSIsPreorder M.carrier β (fsIterLe M.carrier B.f β) (apply B.f β) := by
    refine (fsIter_isPreorder_iff M B.mem B.func hi (B.name_mem hβ)).mpr fun K hK ↦ ?_
    refine ⟨fun p hp ↦ (hl K hK _ hp _ hp).mpr (fun _ hx ↦ hx), fun p hp ↦ ?_, ?_⟩
    · apply (hl K hK _ hp _ h0).mpr
      rw [apply_eq_of_mem (isFunction_of_isFunc h.onto.1) h.zero]
      exact ZFSet.empty_subset _
    · intro p q r hpq hqr
      obtain ⟨hp, hq, -⟩ := mem_fsEvalRel.mp hpq
      have hr := (mem_fsEvalRel.mp hqr).2.1
      exact (hl K hK _ hp _ hr).mpr fun _ hx ↦
        (hl K hK _ hp _ hq).mp hpq ((hl K hK _ hq _ hr).mp hqr hx)
  have hc := fsIter_hasCCC M B.mem B.func β hi
  refine ⟨hpre, (fsIter_isCCC_iff M B.mem B.func hi (B.name_mem hβ) hpre hc).mpr
    fun K hK ↦ ?_⟩
  exact ccc (fsStagePoset M B.mem B.func hi (B.name_mem hβ) hpre hK)
    h (subset_genericExtension _ hK.one_mem he) (hl K hK)


/-- A list in the generic at this split is an actual entry of a condition
from the iteration filter. -/
def Occurs (e β : ZFSet.{u}) (G : Set ZFSet.{u}) (s : ZFSet.{u}) : Prop :=
  ∃ p ∈ G, ∃ ξ, ZFSet.pair β ξ ∈ p ∧ ZFSet.pair ξ s ∈ e

/-- Any natural number occurs in a list at the split, even when the filter
is restricted to an intermediate stage. -/
theorem occurs {hβ : β ∈ aleph2In M.carrier} (h : Codes (aleph1In M.carrier) e)
    (he : e ∈ M.carrier) (hl : Uses B hβ e) (hα : B.Index α) (hb : β ∈ α)
    {G : Set ZFSet.{u}} (hg : IsGeneric (B.poset hα) G) {k : ZFSet.{u}} (hk : k ∈ ZFSet.omega) :
    ∃ s ∈ finSeqs ZFSet.omega, Occurs e β G s ∧ k ∈ ran s := by
  let P := B.poset hα
  let i := B.index_lt hβ
  let j := B.index_succ hβ
  let Q (r : ZFSet.{u}) := ∃ ξ ∈ aleph1In M.carrier, ∃ s ∈ finSeqs ZFSet.omega,
    ZFSet.pair β ξ ∈ r ∧ ZFSet.pair ξ s ∈ e ∧ ∃ n ∈ ZFSet.omega, ZFSet.pair n k ∈ s
  have hw : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hs := finSeqs_mem_of_mem (M := M.carrier) omega_mem
  have hb' := B.index_mem i
  have hk' := trans (omega_mem (M := M.carrier)) hk
  have hd : Definable1 M.carrier Q := by unfold Q; zfdef
  have hsub : insert β β ⊆ α := by
    intro x hx
    exact (ZFSet.mem_insert_iff.mp hx).elim (fun heq ↦ heq ▸ hb) (B.subset_of_mem hα hb ·)
  have hs' : β ⊆ insert β β := fun _ hx ↦ ZFSet.mem_insert_of_mem _ hx
  have dense (p) (hp : p ∈ P.P) : ∃ r ∈ P.P, P.Le r p ∧ Q r := by
    let t := restrict p (insert β β)
    have ht : t ∈ fsDomain M.carrier (insert β β) := Book.restrict_mem_domain hα j hsub hp
    let u := restrict t β
    have hu : u ∈ fsDomain M.carrier β := Book.restrict_mem_domain j i hs' ht
    have old : ∃ s ∈ finSeqs ZFSet.omega, β ∈ dom t → s = apply e (apply t β) := by
      by_cases hbt : β ∈ dom t
      · exact ⟨_, apply_mem_codomain h.onto.1 (Book.dom_apply j ht hbt).1, fun _ ↦ rfl⟩
      · exact ⟨∅, empty_mem_finSeqs_omega, fun h' ↦ (hbt h').elim⟩
    obtain ⟨s, hsf, hold⟩ := old
    have hlst := snoc_mem_finSeqs hsf hk
    obtain ⟨ξ, hξ, hc⟩ := h.onto.2 _ hlst
    have le : (B.poset j).Le (insert (ZFSet.pair β ξ) u) t := by
      refine Book.insert_le hβ hu hξ ht (.refl hu) ?_
      intro _ hbt
      have hv := (Book.dom_apply j ht hbt).1
      refine (fsNameMem_iff_forall_generic M B.mem B.func i (B.name_mem hβ)
        hu hξ hv).mpr fun K hK _ ↦ (hl K hK _ hξ _ hv).mpr ?_
      rw [apply_eq_of_mem (isFunction_of_isFunc h.onto.1) hc, ← hold hbt]
      exact subset_snoc s k
    obtain ⟨hr, -, -, hrp⟩ := fsIter_compat_of_le_restrict (book := B.f) hα j hsub hp
      le.mem_left le
    exact ⟨_, hr, hrp, ξ, hξ, _, hlst, ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _)),
      hc, _, finSeqs_dom_mem_omega hsf, mem_snoc.mpr (.inl rfl)⟩
  obtain ⟨p, hp, ⟨ξ, -, s, hsf, hξ, hc, n, -, hn⟩, -⟩ :=
    hg.meets_definable_denseBelow hg.one_mem hd (fun p hp _ ↦ dense p hp)
  exact ⟨s, hsf, ⟨p, hp, ξ, hξ, hc⟩, mem_ran.mpr ⟨n, hn⟩⟩


/-- Lists at an active split form a chain by end extension. -/
theorem comparable {hβ : β ∈ aleph2In M.carrier} (h : Codes (aleph1In M.carrier) e)
    (he : e ∈ M.carrier) (hl : Uses B hβ e) (hα : B.Index α) (hb : β ∈ α)
    {G : Set ZFSet.{u}} (hg : IsGeneric (B.poset hα) G)
    {s t : ZFSet.{u}} (hs : Occurs e β G s) (ht : Occurs e β G t) : s ⊆ t ∨ t ⊆ s := by
  obtain ⟨p, hp, x, hx, hxs⟩ := hs
  obtain ⟨q, hq, y, hy, hyt⟩ := ht
  obtain ⟨r, hr, hrp, hrq⟩ := hg.directed hp hq
  have hsub := B.subset_of_mem hα hb
  have hK := Book.res_generic hα (B.index_lt hβ) hsub hg
  have hkr := Book.restrict_mem_res hα (B.index_lt hβ) hsub hg hr
  have hm := B.index_mem hα
  have aux (a z w) (hle : (B.poset hα).Le r a) (hz : ZFSet.pair β z ∈ a)
      (hw : ZFSet.pair z w ∈ e) :
      β ∈ dom r ∧ w ⊆ apply e (apply r β) := by
    obtain ⟨hr', ha, hd, hm'⟩ :=
      (mem_fsIterLe_iff (B.index_subset hα) hm).mp hle
    have ha' := mem_dom.mpr ⟨z, hz⟩
    have h1 := (Book.dom_apply hα hr' (hd ha')).1
    have h2 := (Book.dom_apply hα ha ha').1
    have hv := (fsNameMem_iff_forall_generic M B.mem B.func (B.index_lt hβ) (B.name_mem hβ)
      (hK.subset hkr) h1 h2).mp (hm' _ ha' (good h he hl)) _ hK hkr
    have hh := (hl _ hK _ h1 _ h2).mp hv
    rw [apply_eq_of_mem ((mem_fsDomain hm).mp ha).2.2.1 hz,
      apply_eq_of_mem (isFunction_of_isFunc h.onto.1) hw] at hh
    exact ⟨hd ha', hh⟩
  obtain ⟨hd, hsr⟩ := aux _ _ _ hrp hx hxs
  have htr := (aux _ _ _ hrq hy hyt).2
  exact finSeqs_prefix_linear (ZFSet.pair_mem_prod.mp (h.onto.1.1 hxs)).2
    (ZFSet.pair_mem_prod.mp (h.onto.1.1 hyt)).2
    (apply_mem_codomain h.onto.1 (Book.dom_apply hα (hg.subset hr) hd).1) hsr htr

/-- A bounded formula identifying the lists present at a slot. -/
theorem delta_occurs (e b g s : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ Occurs (ρ e) (ρ b) (ρ g).toSet (ρ s) := by
  refine (PureDelta0.bex g (PureDelta0.bex_ran 0
    ((PureDelta0.pair_mem (b+2) 0 1).and (PureDelta0.pair_mem 0 (s+2) (e+2))))).of_iff ?_
  intro ρ
  exact ⟨fun ⟨p, hp, x, _, h1, h2⟩ ↦ ⟨p, hp, x, h1, h2⟩,
    fun ⟨p, hp, x, h1, h2⟩ ↦ ⟨p, hp, x, mem_ran.mpr ⟨_, h1⟩, h1, h2⟩⟩

end TopologyByExample.OpenProblems.Resolved.Dow.Split
