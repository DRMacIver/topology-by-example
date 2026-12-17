/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedBranches
public import TopologyByExample.Theorems.LeafBundle028
public import TopologyByExample.Theorems.LindelofCharacterBound
public import TopologyByExample.Theorems.PSpaceParacompact
public import TopologyByExample.Theorems.SparseTwin007
public import TopologyByExample.Theorems.SparseTwin008
public import TopologyByExample.Theorems.SparseTwin023
public import TopologyByExample.Theorems.SparseTwin058
public import TopologyByExample.Theorems.TinyBundle019
public import TopologyByExample.Theorems.TinyBundle030
public import Mathlib.Topology.Baire.BaireMeasurable

/-!
# Bounded widths in arrays with marked branches

Finitely many branches remain eligible at any given array, reducing its
neighbourhood filter to countably many coordinates. An open set cannot
bound the width on levels far out in the tree.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open TopologyByExample.StoneCechNaturals

namespace TopologyByExample.MarkedBranches

variable {X : Type} {p q : X}

private theorem eligible (hp : p ≠ q) (x : Space p q) :
    {f : C | ∀ n, x.val.1 (n,branchCode f n) = q}.Finite := by
  obtain ⟨N,hw⟩ := x.property.1
  by_contra h
  obtain ⟨F,hF,hc⟩ := Set.Infinite.exists_subset_card_eq h (N+1)
  have ev : ∀ᶠ n : ℕ in atTop, ∀ f ∈ F, ∀ g ∈ F,
      branchCode f n = branchCode g n → f = g := by
    apply (eventually_all_finset F).mpr
    intro f _
    apply (eventually_all_finset F).mpr
    intro g _
    by_cases he : f = g
    · exact Eventually.of_forall fun _ _ ↦ he
    obtain ⟨k,hk⟩ := Function.ne_iff.mp he
    exact (eventually_gt_atTop k).mono fun _ hn e ↦
      (hk ((eq_of_branchCode_eq e).2 k hn)).elim
  obtain ⟨n,hn⟩ := ev.exists
  obtain ⟨S,hS,hsub⟩ := hw n
  have hle : F.card ≤ S.card := Finset.card_le_card_of_injOn (fun f ↦ branchCode f n)
    (fun f hf ↦ hsub _ (by rw [show x.val.1 (n,branchCode f n) = q from hF hf n]; exact hp.symm))
    (fun _ hf _ hg ↦ hn _ hf _ hg)
  omega

/-- Mark a single branch. -/
def single (p q : X) (f : C) : Space p q := by
  classical
  refine ⟨(fun i ↦ if i.2 = branchCode f i.1 then q else p,
    fun g ↦ if g = f then q else p),⟨1,fun n ↦ ⟨{branchCode f n},by simp,?_⟩⟩,?_⟩
  · intro k hk
    by_contra h
    simp at h
    simp [h] at hk
  · intro g hg n
    by_cases h : g = f
    · simp [h]
    · simp [h] at hg

/-- A different single mark gives a different point. -/
theorem many (hp : p ≠ q) : Function.Injective (single p q) := by
  intro f g h
  by_contra he
  have := congrArg (fun z : Space p q ↦ z.val.2 f) h
  simp [single,he,hp.symm] at this

variable [TopologicalSpace X] [T2Space X]

/-- Countably many points miss an open condition on a fresh mark. -/
theorem notSep (hp : p ≠ q) : ¬SeparableSpace (Space p q) := by
  intro h
  obtain ⟨D,hd,hd'⟩ := exists_countable_dense (Space p q)
  have hc := hd.biUnion fun x _ ↦ (eligible hp x).countable
  have hnu : ¬(Set.univ : Set C).Countable := by
    rw [countable_univ_iff, ← Cardinal.mk_le_aleph0_iff]
    simpa [C] using Cardinal.aleph0_lt_continuum.not_ge
  obtain ⟨f,hf⟩ := Set.nonempty_compl.mpr (fun he ↦ hnu (he ▸ hc))
  have ho : IsOpen {x : Space p q | x.val.2 f ≠ p} :=
    isOpen_ne_fun (by fun_prop) continuous_const
  obtain ⟨x,hx,hD⟩ := hd'.inter_open_nonempty _ ho ⟨single p q f, by
    change (single p q f).val.2 f ≠ p
    simpa [single] using hp.symm⟩
  exact hf (mem_iUnion₂.mpr ⟨x,hD,x.property.2 f hx⟩)

/-- Only finitely many marks must be monitored at a point. -/
theorem first [FirstCountableTopology X] (hp : p ≠ q) :
    FirstCountableTopology (Space p q) := by
  constructor
  intro x
  let F := {f : C | ∀ n, x.val.1 (n,branchCode f n) = q}
  have : Finite F := (eligible hp x).to_subtype
  let g (y : Space p q) := (y.val.1, fun f : F ↦ y.val.2 f.val)
  have cg : Continuous g := by unfold g; fun_prop
  let L := comap g (𝓝 (g x))
  have ht : Tendsto g L (𝓝 (g x)) := tendsto_comap
  have h : 𝓝 x = L := by
    apply le_antisymm (tendsto_iff_comap.mp (cg.tendsto x))
    change Tendsto id L (𝓝 x)
    apply tendsto_subtype_rng.mpr
    refine ht.fst_nhds.prodMk_nhds (tendsto_pi_nhds.mpr ?_)
    intro f
    by_cases hf : f ∈ F
    · exact tendsto_pi_nhds.mp ht.snd_nhds ⟨f,hf⟩
    have hx : x.val.2 f = p := by_contra fun h ↦ hf (x.property.2 f h)
    obtain ⟨n,hn⟩ := not_forall.mp hf
    rw [hx]
    have he := (tendsto_pi_nhds.mp ht.fst_nhds (n,branchCode f n)).eventually
      (isOpen_compl_singleton.mem_nhds hn)
    exact tendsto_const_nhds.congr' (he.mono fun y hy ↦
      Eq.symm (by_contra fun h ↦ hy (y.property.2 f h n)))
  rw [h]
  unfold L
  infer_instance

private theorem closedWidth (p : X) (N : ℕ) :
    IsClosed {x : Ambient X | Width p N x.1} := by
  apply isOpen_compl_iff.mp
  apply isOpen_iff_forall_mem_open.mpr
  intro x hx
  obtain ⟨n,hn⟩ := not_forall.mp (show ¬Width p N x.1 from hx)
  let S := {k | x.1 (n,k) ≠ p}
  have he : ∃ F : Finset ℕ, ↑F ⊆ S ∧ N < F.card := by
    by_cases h : S.Finite
    · refine ⟨h.toFinset, by simp, lt_of_not_ge fun hl ↦ hn ⟨h.toFinset,hl,?_⟩⟩
      exact fun _ hk ↦ h.mem_toFinset.mpr hk
    · obtain ⟨F,hF,hc⟩ := Set.Infinite.exists_subset_card_eq h (N+1)
      exact ⟨F,hF,by omega⟩
  obtain ⟨F,hF,hc⟩ := he
  refine ⟨⋂ k ∈ F, {y : Ambient X | y.1 (n,k) ≠ p}, ?_,
    isOpen_biInter_finset fun _ _ ↦ isOpen_ne_fun (by fun_prop) continuous_const,
    mem_iInter₂.mpr fun _ hk ↦ hF hk⟩
  intro y hy h
  obtain ⟨G,hg,hs⟩ := h n
  exact hc.not_ge ((Finset.card_le_card (show F ⊆ G from
    fun k hk ↦ hs k (mem_iInter₂.mp hy k hk))).trans hg)

private theorem closedValid (p q : X) : IsClosed {x : Ambient X | Valid p q x} := by
  have he : {x : Ambient X | Valid p q x} =
      ⋂ f : C, ⋂ n : ℕ, ({x | x.2 f = p} ∪ {x | x.1 (n,branchCode f n) = q}) := by
    ext x
    simp only [mem_ofPred_eq,Valid,mem_iInter,mem_union]
    grind
  rw [he]
  exact isClosed_iInter fun _ ↦ isClosed_iInter fun _ ↦
    (isClosed_eq (by fun_prop) continuous_const).union (isClosed_eq (by fun_prop) continuous_const)

private def layer (p q : X) (N : ℕ) : Set (Space p q) := {x | Width p N x.val.1}

omit [TopologicalSpace X] [T2Space X] in
private theorem cover : (⋃ n, layer p q n) = Set.univ := eq_univ_of_forall fun x ↦
  mem_iUnion.mpr x.property.1

instance [CompactSpace X] : SigmaCompactSpace (Space p q) := by
  apply isSigmaCompact_univ_iff.mp
  rw [← cover]
  apply isSigmaCompact_iUnion
  intro N
  apply IsCompact.isSigmaCompact
  have hemb : IsInducing (Subtype.val : Space p q → Ambient X) := ⟨rfl⟩
  rw [hemb.isCompact_iff]
  have he : Subtype.val '' layer p q N =
      {x : Ambient X | Width p N x.1} ∩ {x : Ambient X | Valid p q x} := by
    ext x
    constructor
    · rintro ⟨y,hy,rfl⟩
      exact ⟨hy,y.property.2⟩
    · exact fun h ↦ ⟨⟨x,⟨N,h.1⟩,h.2⟩,h.1,rfl⟩
  rw [he]
  exact ((closedWidth _ _).inter (closedValid _ _)).isCompact

private def fill (x : Space p q) (N n : ℕ) : Space p q := by
  let k := x.property.1.choose
  have hk := x.property.1.choose_spec
  refine ⟨(fun i ↦ if i.1 = n ∧ i.2 ≤ N then q else x.val.1 i, x.val.2),
    ⟨k+(N+1),fun j ↦ ?_⟩,?_⟩
  · obtain ⟨F,hF,h⟩ := hk j
    refine ⟨F ∪ Finset.range (N+1), (Finset.card_union_le _ _).trans
      (by simpa using hF), fun l hl ↦ ?_⟩
    by_cases he : l ≤ N
    · exact Finset.mem_union_right _ (Finset.mem_range.mpr (by omega))
    · exact Finset.mem_union_left _ (h _ (by simpa [he] using hl))
  · intro f hf m
    simp [x.property.2 f hf m]

/-- Every width bound is nowhere dense. -/
theorem meagre (hp : p ≠ q) : IsMeagre (Set.univ : Set (Space p q)) := by
  have h (N : ℕ) : IsNowhereDense (layer p q N) := by
    have hc : IsClosed (layer p q N) := (closedWidth p N).preimage continuous_subtypeVal
    rw [IsNowhereDense,hc.closure_eq]
    apply eq_empty_iff_forall_notMem.mpr
    intro x hx
    have ht : Tendsto (fill x N) atTop (𝓝 x) := by
      apply tendsto_subtype_rng.mpr
      refine Tendsto.prodMk_nhds (tendsto_pi_nhds.mpr ?_) tendsto_const_nhds
      intro i
      apply tendsto_const_nhds.congr'
      filter_upwards [eventually_gt_atTop i.1] with n hn
      simp [hn.ne]
    obtain ⟨n,hn⟩ := (ht.eventually (mem_interior_iff_mem_nhds.mp hx)).exists
    obtain ⟨S,hS,hsub⟩ := hn n
    have hle : Finset.range (N+1) ⊆ S := by
      intro k hk
      have hk' : k ≤ N := Nat.le_of_lt_succ (Finset.mem_range.mp hk)
      exact hsub k (by simp [fill,hk',hp.symm])
    simpa using (Finset.card_le_card hle).trans hS
  rw [← cover]
  exact isMeagre_iUnion fun n ↦ (h n).isMeagre

open Cardinal in
/-- The cardinality of the space is continuum. -/
theorem card [FirstCountableTopology X] [CompactSpace X] (hp : p ≠ q) :
    #(Space p q) = 𝔠 := by
  have : FirstCountableTopology (Space p q) := first hp
  apply le_antisymm CardinalFunctions.cardinal_le_continuum_of_firstCountable_lindelof
  simpa [C] using mk_le_of_injective (many hp)

end TopologyByExample.MarkedBranches
