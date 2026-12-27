/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NFoldCells.Attachment

/-!
# Extending branches at a frontier

We say that a subcontinuum leaves a closed set if it admits arbitrarily
close connected extensions outside that set. A bound on the number of
arms forces local intersection among sets which leave. Given such a set
inside the core, one can also increase the number of arms by one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.NFoldCells

variable {X : Type*} [TopologicalSpace X] {L H G P : Set X} {m n : ℕ}

/-- The set P can be extended outside G within every neighborhood,
using only the part L of the ambient space. -/
def Leaves (L G P : Set X) : Prop :=
  ∀ U : Set X, IsOpen U → P ⊆ U → ∃ D : Set X,
    IsCompact D ∧ IsConnected D ∧ D ⊆ L ∩ U ∧ P ⊆ D ∧ (D \ G).Nonempty

variable [T2Space X]

/-- If the number of arms is bounded, all sufficiently close continua
leaving G meet the prescribed compact set P. -/
theorem local_intersection (hno : ¬ HasOd H ∅ m) (hl : L ⊆ H)
    (hc : IsCompact G) (hp : IsConnected G) (hg : G ⊆ L) (hq : IsCompact P) :
    ∃ U, IsOpen U ∧ P ⊆ U ∧ ∀ Q ⊆ U, Q.Nonempty → Q ⊆ G →
      Leaves L G Q → (P ∩ Q).Nonempty := by
  by_contra! h
  have aux (d : ℕ) : ∃ B : Fin d → Set X, Arms H G B ∧ ∀ i, Disjoint P (B i) := by
    induction d with
    | zero => exact ⟨fun i ↦ i.elim0, ⟨fun i ↦ i.elim0, fun i ↦ i.elim0⟩, fun i ↦ i.elim0⟩
    | succ d ih =>
      obtain ⟨B, hb, hd⟩ := ih
      let V := (⋃ i, B i)ᶜ
      have hv : IsOpen V := (isCompact_iUnion fun i ↦ (hb.branch i).compact).isClosed.isOpen_compl
      have hs : P ⊆ V := fun _ hx hy ↦ by
        obtain ⟨i, hi⟩ := mem_iUnion.mp hy
        exact disjoint_left.mp (hd i) hx hi
      obtain ⟨Q, hQ, hne, hqg, hle, hdis⟩ := h V hv hs
      have hq' : Q ⊆ V \ P := fun x hx ↦ ⟨hQ hx, fun hy ↦
        notMem_empty x (hdis ▸ (show x ∈ P ∩ Q from ⟨hy, hx⟩))⟩
      obtain ⟨D, hdc, hdp, hds, hqd, hdo⟩ := hle _ (hv.sdiff hq.isClosed) hq'
      have hbranch : Branch H G D := ⟨hdc, hdp, hds.trans (inter_subset_left.trans hl),
        hne.mono (subset_inter hqg hqd), hdo⟩
      have hi (i) : D ∩ B i ⊆ G := fun _ hx ↦
        ((hds hx.1).2.1 (mem_iUnion.mpr ⟨i, hx.2⟩)).elim
      refine ⟨_, hb.cons hbranch hi, ?_⟩
      intro i
      cases i using Fin.cases with
      | zero => exact disjoint_left.mpr fun _ hx hy ↦ (hds hy).2.2 hx
      | succ j => simpa only [Fin.cons_succ] using hd j
  obtain ⟨B, hb, -⟩ := aux m
  exact hno ⟨G, hc, hp, empty_subset _, hg.trans hl, B, hb⟩

/-- An od in G whose core contains P acquires a further arm in L if P
can leave G in L. The original arm witnesses are protected by choosing
the extension to avoid finitely many points. -/
theorem HasOd.extend [CompactSpace X] (h : HasOd G P n) (hm : 1 ≤ m)
    (hno : ¬ HasOd H ∅ m) (hl : L ⊆ H) (hg : G ⊆ L)
    (hp : IsConnected P) (he : Leaves L G P) : HasOd L P (n + 1) := by
  obtain ⟨A, hc, ha, hs, hA, B, hb⟩ := h
  choose c h₁ h₂ using fun i ↦ (hb.branch i).outside
  let U := (range c)ᶜ
  have hu : IsOpen U := (finite_range c).isClosed.isOpen_compl
  have hu' : P ⊆ U := by
    rintro _ hx ⟨i, rfl⟩
    exact h₂ i (hs hx)
  obtain ⟨D, hdc, hdp, hd, hpd, hw⟩ := he U hu hu'
  let M := body A B
  have hmg : M ⊆ G := hb.subset hA
  have hpm : P ⊆ M := hs.trans core_subset
  have hdm : (D \ M).Nonempty := hw.mono (sdiff_subset_sdiff_right hmg)
  obtain ⟨E, hE, hpe, hep⟩ := connected_attachment hm hno hdc hdp
    (hd.trans (inter_subset_left.trans hl)) (hb.compact hc) (hb.connected ha)
    (hmg.trans (hg.trans hl)) hdm (subset_inter hpd hpm) hp
  let A' := A ∪ E ∩ M
  have hss : A ⊆ A' := subset_union_left
  have ham : A' ⊆ M := union_subset core_subset inter_subset_right
  have hec : IsCompact (E ∩ M) := hE.compact.inter_right (hb.compact hc).isClosed
  have hae : IsConnected A' := ha.union (hp.nonempty.mono (subset_inter hs hpe)) hep
  have hB : Arms L A' B := by
    refine ⟨fun i ↦ ?_, fun _ _ hij ↦ (hb.independent hij).trans hss⟩
    have h' := hb.branch i
    refine ⟨h'.compact, h'.connected, h'.subset.trans hg,
      h'.meets.mono (inter_subset_inter_left _ hss), c i, h₁ i, ?_⟩
    rintro (hy | hy)
    · exact h₂ i hy
    · exact (hd (hE.subset hy.1)).2 (mem_range_self i)
  have he' : Branch L A' E :=
    ⟨hE.compact, hE.connected, hE.subset.trans (hd.trans inter_subset_left),
      hp.nonempty.mono (subset_inter (hs.trans hss) (hpe.trans inter_subset_left)),
      hE.outside.mono (sdiff_subset_sdiff_right ham)⟩
  exact ⟨A', hc.union hec, hae, hs.trans hss, ham.trans (hmg.trans hg), _,
    hB.cons he' (fun i _ hx ↦ Or.inr ⟨hx.1, branch_subset i hx.2⟩)⟩

end TopologyByExample.NFoldCells
