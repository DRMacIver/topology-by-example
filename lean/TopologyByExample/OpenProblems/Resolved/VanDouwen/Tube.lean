/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.VanDouwen.Box

/-!
# Neighbourhoods determined by countably many compact sets

A set is open on the compact sets selected so far when its complement
meets each in a closed set. Any such neighbourhood of zero contains the
sum of a smaller such neighbourhood with itself. Exhaust the space by
increasing compact sets and apply the tube lemma at each step.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.VanDouwen

open TopologicalSpace
open Cardinal hiding univ

variable {S : Seqs}

/-- Every compact expression has open trace. -/
def OpenOn (S : Seqs) (U : Set G) : Prop :=
  ∀ a : Box S, IsClosed (a.val \ U)

/-- Both summands come from the same neighbourhood. -/
def Double (V U : Set G) : Prop := ∀ x ∈ V, ∀ y ∈ V, x + y ∈ U

private theorem exhaust (hc : S.Countable) :
    ∃ b : ℕ → Box S, (b 0).val = {0} ∧ Monotone (fun n ↦ (b n).val) ∧
      ∀ a : Box S, ∃ n, a.val ⊆ (b n).val := by
  have : Countable S := hc.to_subtype
  have : Nonempty (Box S) := ⟨.pt 0⟩
  obtain ⟨e,he⟩ := exists_surjective_nat (Box S)
  let b : ℕ → Box S := Nat.rec (.pt 0) fun n a ↦ .pair a (e n)
  refine ⟨b,rfl,monotone_nat_of_le_succ (fun n ↦ subset_union_left),fun a ↦ ?_⟩
  obtain ⟨n,rfl⟩ := he a
  exact ⟨n+1,subset_union_right⟩

private theorem grow {U C : Set G} (ho : OpenOn S U) (hc : IsCompact C)
    (hd : Double C U) (b : Box S) :
    ∃ V : Set G, IsOpen V ∧ C ⊆ V ∧ Double (closure V ∩ b.val) U := by
  let R := ((b.sum b).val \ U)ᶜ
  have hr : IsOpen R := (ho _).isOpen_compl
  have hp : C ×ˢ C ⊆ (fun p : G × G ↦ p.1 + p.2) ⁻¹' R :=
    fun _ h hn ↦ hn.2 (hd _ h.1 _ h.2)
  obtain ⟨A,B,hA,hB,ha,hb,hab⟩ := generalized_tube_lemma hc hc (hr.preimage continuous_add) hp
  obtain ⟨V,hv,hsub,hcl⟩ :=
    hc.exists_isOpen_closure_subset ((hA.inter hB).mem_nhdsSet.mpr (subset_inter ha hb))
  refine ⟨V,hv,hsub,fun x hx y hy ↦ ?_⟩
  have hm : x + y ∈ R := hab (mk_mem_prod (hcl hx.1).1 (hcl hy.1).2)
  by_contra he
  exact hm ⟨⟨x,hx.2,y,hy.2,rfl⟩,he⟩

theorem OpenOn.shrink (hc : S.Countable) (hs : ∀ z ∈ S, Tendsto z atTop (𝓝 0))
    {U : Set G} (ho : OpenOn S U) (h0 : 0 ∈ U) :
    ∃ V, OpenOn S V ∧ 0 ∈ V ∧ Double V U := by
  classical
  obtain ⟨b,hb,hm,he⟩ := exhaust hc
  have hk (n) : IsCompact (b n).val := (b n).compact_in inferInstance hs
  let Good (n : ℕ) (C : Set G) := C ⊆ (b n).val ∧ IsCompact C ∧ Double C U
  have step (n) (C : Set G) (h : Good n C) :
      ∃ D, Good (n+1) D ∧ ∃ V, IsOpen V ∧ C ⊆ V ∧ V ∩ (b (n+1)).val ⊆ D := by
    obtain ⟨V,hv,hc',hd⟩ := grow ho h.2.1 h.2.2 (b (n+1))
    exact ⟨_,⟨inter_subset_right,(hk _).inter_left isClosed_closure,hd⟩,
      V,hv,hc',inter_subset_inter_left _ subset_closure⟩
  have hi : Good 0 {0} :=
    ⟨hb.symm.subset,isCompact_singleton,by
      rintro x (rfl : x = 0) y (rfl : y = 0)
      simpa using h0⟩
  let C : ∀ n, {D // Good n D} := Nat.rec ⟨{0},hi⟩ fun n c ↦
    ⟨(step n c.val c.property).choose,(step n c.val c.property).choose_spec.1⟩
  have hg (n) : ∃ V, IsOpen V ∧ (C n).val ⊆ V ∧ V ∩ (b (n+1)).val ⊆ (C (n+1)).val :=
    (step n (C n).val (C n).property).choose_spec.2
  have hC : Monotone (fun n ↦ (C n).val) := by
    refine monotone_nat_of_le_succ fun n x hx ↦ ?_
    obtain ⟨_,_,h₁,h₂⟩ := hg n
    exact h₂ ⟨h₁ hx,hm (Nat.le_succ _) ((C n).property.1 hx)⟩
  let V := ⋃ n, (C n).val
  refine ⟨V,fun a ↦ ?_,mem_iUnion.mpr ⟨0,rfl⟩,fun x hx y hy ↦ ?_⟩
  · obtain ⟨m,hsub⟩ := he a
    apply isClosed_of_closure_subset
    intro x hx
    have hx' : x ∈ a.val :=
      (a.compact_in inferInstance hs).isClosed.closure_subset_iff.mpr sdiff_subset hx
    refine ⟨hx',fun hv ↦ ?_⟩
    obtain ⟨n,hn⟩ := mem_iUnion.mp hv
    obtain ⟨W,hw,h₁,h₂⟩ := hg (max n m)
    obtain ⟨y,hy,hya,hyv⟩ := mem_closure_iff.mp hx W hw (h₁ (hC (le_max_left _ _) hn))
    exact hyv (mem_iUnion.mpr ⟨_,h₂ ⟨hy,hm
      ((le_max_right n m).trans (Nat.le_succ _)) (hsub hya)⟩⟩)
  · obtain ⟨n,hn⟩ := mem_iUnion.mp hx
    obtain ⟨m,hm'⟩ := mem_iUnion.mp hy
    exact (C (max n m)).property.2.2 _ (hC (le_max_left _ _) hn) _ (hC (le_max_right _ _) hm')

end TopologyByExample.OpenProblems.Resolved.VanDouwen
