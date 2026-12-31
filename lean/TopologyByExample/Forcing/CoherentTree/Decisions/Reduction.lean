/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentTree.Decisions.Branches
public import TopologyByExample.Forcing.CoherentTree.Specialise
import TopologyByExample.Forcing.Capture.Frame.Events.Bound
import TopologyByExample.Forcing.SouslinExtension.Sequences
import TopologyByExample.Forcing.FormulaMeta.Forcing
import TopologyByExample.Forcing.Boolean.Semantics

/-!
# Reducing Souslin trees in an extension to ground trees

If adding a branch of a coherent Souslin tree S leaves a Souslin tree, there was
a Souslin tree in the ground model which acquires no cofinal branch in *any*
extension by S. First read an index tree below a node that forces the antichain
bound as well. The tree of minimal decisions is then ccc. Its decision tree is
the required binary tree.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CoherentTree

open TransitiveModel SouslinPair

variable {N : CTM.{u}} {S : ZFSet.{u}} {hS : S ∈ N.carrier}
  {hT : IsBinarySouslinTreeIn N.carrier S} {b : Set ZFSet.{u}}

/-- Choose a root below which every reading has countable antichains. -/
private theorem exists_ccc_reading (hb : IsGeneric (souslinTreePoset S hS hT) b)
    (hsou : ExistsBinarySouslinTreeIn (N.extend _ hb).carrier) :
    ∃ E q R, Reading N hS hT E q R ∧
      ∀ G (hg : IsGeneric (souslinTreePoset S hS hT) G), q ∈ G →
        ∀ A ∈ (N.extend _ hg).carrier, A ⊆ aleph1In N.carrier →
          ¬ IsCountableIn (N.extend _ hg).carrier A →
            ∃ α ∈ A, ∃ β ∈ A, ZFSet.pair α β ∈ R G := by
  obtain ⟨E, s₀, R, r, hr, ha⟩ := exists_reading_of_isGeneric hb hsou
  let P := souslinTreePoset S hS hT
  have h := (cone% P [e := P.checkName r.mem, k := P.checkName aleph1In_mem,
      g := P.genericName] in V =>
    ∀ A ∈ V, A ⊆ k → ¬ IsCountableIn V A →
      ∃ α ∈ A, ∃ β ∈ A, ∃ s ∈ g, ZFSet.pair s (ZFSet.pair α β) ∈ e) hb
  simp only [forcing_simps] at h
  obtain ⟨p, hp, hforce⟩ := h fun A hA hs hn ↦ by
    obtain ⟨α, hα, β, hβ, h⟩ := ha A hA hs hn
    obtain ⟨s, hsb, hs'⟩ := (r.read b hb α (hs hα) β (hs hβ)).mp h
    exact ⟨_, hα, _, hβ, s, (mem_genericSet hb.subset).mpr hsb, hs'⟩
  obtain ⟨q, hq, hqp, hqr⟩ := hb.directed hp hr
  have hread : Reading N hS hT E q R :=
    { r with
      node := hb.subset hq
      tree := fun G hg hqG ↦ r.tree G hg (hg.upward hqG r.node hqr) }
  refine ⟨E, q, R, hread, fun G hg hqG A hA hs hn ↦ ?_⟩
  obtain ⟨α, hα, β, hβ, s, hsg, h⟩ := hforce G hg (hg.upward hqG (hb.subset hp) hqp) A hA hs hn
  exact ⟨α, hα, β, hβ, (r.read G hg α (hs hα) β (hs hβ)).mpr
    ⟨_, (mem_genericSet hg.subset).mp hsg, h⟩⟩

namespace Reading

variable {E q : ZFSet.{u}} {R : Set ZFSet.{u} → ZFSet.{u}} (r : Reading N hS hT E q R)

private theorem countable_column {A β : ZFSet.{u}} (ha : A ∈ N.carrier)
    (hax : A ⊆ r.X) (hβ : β ∈ aleph1In N.carrier) :
    IsCountableIn N.carrier (ZFSet.sep (fun x ↦ ∃ s ∈ S, x = ZFSet.pair s β) A) := by
  have hv := N.model.trans aleph1In_mem hβ
  have hy : ZFSet.sep (fun s ↦ ZFSet.pair s β ∈ A) S ∈ N.carrier :=
    sep_mem_of_definable (by zfdef) hS
  have hc := hT.2.2.2.2.2 _ hy ZFSet.sep_subset fun s hs t ht hn h ↦ by
    obtain ⟨hs, ha⟩ := ZFSet.mem_sep.mp hs
    exact hn ((mem_specialNodes.mp (hax (ZFSet.mem_sep.mp ht).2)).2.2.2 s hs h
      (mem_specialNodes.mp (hax ha)).2.2.1)
  refine isCountableIn_of_injective (sep_mem_of_definable (by zfdef) ha) hy hc
    (R := fun s x ↦ x = ZFSet.pair s β) (by zfdef) (fun x hx ↦ ?_)
    fun _ _ _ _ _ _ e f ↦ e.trans f.symm
  obtain ⟨hx, s, hs, rfl⟩ := ZFSet.mem_sep.mp hx
  exact ⟨_, ZFSet.mem_sep.mpr ⟨hs, hx⟩, rfl⟩

open CaptureEvents in
private theorem antichain_countable
    (ha : ∀ G (hg : IsGeneric (souslinTreePoset S hS hT) G), q ∈ G →
      ∀ A ∈ (N.extend _ hg).carrier, A ⊆ aleph1In N.carrier →
        ¬ IsCountableIn (N.extend _ hg).carrier A →
          ∃ α ∈ A, ∃ β ∈ A, ZFSet.pair α β ∈ R G)
    {A : ZFSet.{u}} (hA : A ∈ N.carrier) (hax : A ⊆ r.X)
    (haD : ∀ x ∈ A, ∀ y ∈ A, ZFSet.pair x y ∉ r.D) :
    IsCountableIn N.carrier A := by
  let P := souslinTreePoset S hS hT
  let test (p β : ZFSet.{u}) := ∃ s ∈ S, ZFSet.pair s β ∈ A ∧ s ⊆ p
  let C := ZFSet.pairSep test S (aleph1In N.carrier)
  have he : Code P (aleph1In N.carrier) C := by
    refine Code.of_pred aleph1In_mem (R := test) (by unfold test; zfdef) ?_
    rintro p _ t _ h _ _ ⟨s, hs, hsa, hsp⟩
    exact ⟨_, hs, hsa, fun _ hx ↦ ((souslinTreePoset_le_iff hS hT).mp h).2.2 (hsp hx)⟩
  obtain ⟨δ, hδ, hbd⟩ := bounded (souslinTreePoset_hasCCC S hS hT) he fun G hg ↦ by
    let Y := eval (aleph1In N.carrier) C G
    have hy : Y ∈ (N.extend _ hg).carrier := eval_mem hg aleph1In_mem he.mem
    have hsub : Y ⊆ aleph1In N.carrier := ZFSet.sep_subset
    have read (β) (hβ : β ∈ Y) : ∃ s ∈ G, ZFSet.pair s β ∈ A := by
      obtain ⟨p, hp, h⟩ := he.eval_iff.mp hβ
      obtain ⟨-, -, s, hs, hsa, hsp⟩ := pair_mem_pairSep.mp h
      exact ⟨_, (isBranch_of_isGeneric hS hT hg).down _ hp s hs hsp, hsa⟩
    have hc : IsCountableIn (N.extend _ hg).carrier Y := by
      by_contra hn
      obtain ⟨β, hβ⟩ : ∃ β, β ∈ Y := by
        by_contra! h
        exact hn (isCountableIn_of_subset hy omega_mem (fun _ hm ↦ (h _ hm).elim)
          isCountableIn_omega)
      obtain ⟨s, hs, hsa⟩ := read β hβ
      have hq := (isBranch_of_isGeneric hS hT hg).down _ hs q r.node
        (mem_specialNodes.mp (hax hsa)).2.2.1.1
      obtain ⟨α, hα, β, hβ, hαβ⟩ := ha G hg hq _ hy hsub hn
      obtain ⟨s, hs, hsa⟩ := read α hα
      obtain ⟨t, ht, hta⟩ := read β hβ
      exact haD _ hsa _ hta ((r.order_iff hg (hax hsa) (hax hta) hs ht).mpr hαβ)
    obtain ⟨hy', hc'⟩ := souslinTree_countable_mem N hS hT hg aleph1In_mem hy hc hsub
    obtain ⟨γ, hγ, hb⟩ := exists_bound_of_isCountableIn_aleph1 hy' hsub hc'
    exact ⟨γ, hγ, fun α _ hs hh ↦ ZFSet.mem_irrefl _ (hs (hb α (he.eval_iff.mpr hh)))⟩
  refine isCountableIn_of_cover (N.model.trans aleph1In_mem hδ) hA
    (isCountableIn_of_mem_aleph1In hδ) (R := fun β x ↦ ∃ s ∈ S, x = ZFSet.pair s β)
    (by zfdef) (fun β hβ ↦ r.countable_column hA hax
      (isOrdinal_aleph1In.isTransitive _ hδ hβ)) fun x hx ↦ ?_
  obtain ⟨s, β, rfl⟩ := specialNodes_cases (hax hx)
  obtain ⟨hs, hβ, -⟩ := mem_specialNodes.mp (hax hx)
  have h (hδβ : δ ⊆ β) : False := hbd β hβ hδβ s hs
    (pair_mem_pairSep.mpr ⟨hs, hβ, s, hs, hx, fun _ h ↦ h⟩)
  rcases (ord hβ).mem_trichotomous (ord hδ) with h' | rfl | h'
  · exact ⟨β, h', s, hs, rfl⟩
  · exact (h (fun _ h ↦ h)).elim
  · exact (h ((ord hβ).isTransitive _ h')).elim

private theorem souslinOrder (hc : Coherent S)
    (ha : ∀ G (hg : IsGeneric (souslinTreePoset S hS hT) G), q ∈ G →
      ∀ A ∈ (N.extend _ hg).carrier, A ⊆ aleph1In N.carrier →
        ¬ IsCountableIn (N.extend _ hg).carrier A →
          ∃ α ∈ A, ∃ β ∈ A, ZFSet.pair α β ∈ R G) :
    SouslinOrder N.carrier r.X r.D := by
  obtain ⟨G, hg, hq⟩ := exists_generic N (souslinTreePoset S hS hT) r.node
  have hd := r.thin hc hg
  have hv := subset_genericExtension _ hg.one_mem
  refine ⟨⟨hd.irrefl, hd.trans, hd.tree, fun y hy ↦ ?_, fun C hC hs h ↦ ?_⟩,
    r.X_mem, r.D_mem, fun hx ↦ ?_, fun _ hA hs h ↦ r.antichain_countable ha hA hs h⟩
  · have hD := r.D_mem
    have hy' := N.model.trans r.X_mem hy
    exact (souslinTree_countable_mem N hS hT hg r.X_mem
      (hv (sep_mem_of_definable (by zfdef) r.X_mem)) (hd.preds y hy) ZFSet.sep_subset).2
  · exact (souslinTree_countable_mem N hS hT hg r.X_mem
      (hv hC) (hd.chain C (hv hC) hs h) hs).2
  refine not_isCountableIn_aleph1In (isCountableIn_of_injective aleph1In_mem r.X_mem hx
    (R := fun x β ↦ ∃ s ∈ S, x = ZFSet.pair s β) (by zfdef) (fun β hβ ↦ ?_) ?_)
  · obtain ⟨s, hs, h⟩ := r.exists_node hg hq hβ
    exact ⟨_, h, s, hg.subset hs, rfl⟩
  rintro _ _ _ _ _ _ ⟨_, _, rfl⟩ ⟨_, _, he⟩
  exact (ZFSet.pair_inj.mp he).2

end Reading

/-- Read a Souslin tree in a coherent tree extension as a Souslin order on pairs
in the ground model. The reading retains the relation decided by each node. -/
theorem exists_souslin_reading (hc : Coherent S)
    (hb : IsGeneric (souslinTreePoset S hS hT) b)
    (hsou : ExistsBinarySouslinTreeIn (N.extend _ hb).carrier) :
    ∃ E q R, ∃ r : Reading N hS hT E q R, SouslinOrder N.carrier r.X r.D := by
  obtain ⟨E, q, R, r, ha⟩ := exists_ccc_reading hb hsou
  exact ⟨E, q, R, r, r.souslinOrder hc ha⟩

/-- A Souslin tree after forcing with a coherent Souslin tree S gives a ground
Souslin tree which acquires no cofinal branch in any extension by S. -/
theorem exists_branchless_of_extension (hc : Coherent S)
    (hb : IsGeneric (souslinTreePoset S hS hT) b)
    (hsou : ExistsBinarySouslinTreeIn (N.extend _ hb).carrier) :
    ∃ U ∈ N.carrier, IsBinarySouslinTreeIn N.carrier U ∧
      ∀ G (hg : IsGeneric (souslinTreePoset S hS hT) G),
        Branchless (N.extend _ hg).carrier U := by
  obtain ⟨_, _, _, r, h⟩ := exists_souslin_reading hc hb hsou
  obtain ⟨_, _, H⟩ := h.exists_history
  exact ⟨_, H.tree_mem, H.souslin, fun G hg ↦ H.branchless
    (subset_genericExtension _ hg.one_mem)
    (ccc_aleph1In_eq N _ (souslinTreePoset_hasCCC S hS hT) hg) (r.thin hc hg)⟩

end TopologyByExample.Forcing.CoherentTree
