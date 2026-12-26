/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Pairing.Existence

/-!
# The chain condition at the terminal cut

Choose the isomorphic models after selecting the location table.
First take a common horizontal generic through the two conditions
of the table. In the vertical order the two reductions come from
the same common cut, where the alignment argument applies. Crossing
the reductions gives compatibility of the proposed antichain entries.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CapturePairing

open TransitiveModel PPointLimit TreePoset
open CaptureCuts CaptureThreads CaptureMixed

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q R : ForcingPoset V}
  {A B C D E F H I K L N S T U X Y Z : ZFSet.{u}}
  {a b c d e f g h i j k l m n p q r s t u v w x y z α β γ δ η θ θ' ξ τ σ ζ π : ZFSet.{u}}
  {G G' J : Set ZFSet.{u}}

open CaptureStages CaptureIteration ProperIteration

variable {Λ : Layout M} {κ : ZFSet.{u}}

namespace Setup

variable (s₀ : Setup Λ X)

/-- Reduction names occupying the same position in the models
give compatible conditions. -/
theorem vertical (hc : Compatible Λ X) (hg : IsGeneric (Λ.hor s₀.end_mem) G)
    (ha : a ∈ s₀.i) (hk : a ∈ s₀.K) (ht : τ ∈ s₀.K)
    {hb : b ∈ aleph2In M.carrier} {hd : d ∈ aleph2In M.carrier} (hj : b ∈ s₀.j)
    (h₁ : Located hg s₀.pair.first (isOrdinal_aleph2In.mem_trans ha s₀.pair.first) hb f τ)
    (h₂ : Located hg s₀.pair.second (isOrdinal_aleph2In.mem_trans ha s₀.pair.first) hd f
      (apply s₀.h τ)) :
    (Λ.order hg).Compat (apply (val G f) s₀.i) (apply (val G f) s₀.j) := by
  have h := s₀.pair
  have ha' := isOrdinal_aleph2In.mem_trans ha h.first
  have hcom : s₀.Common a := ⟨ha', hk, h.same hk ha⟩
  have e₂ := earlier_cut hg h.second
  have hlt := (isOrdinal_aleph2In.mem h.second).mem_trans ha h.lt
  refine crossing (inside hg ha' h.first ha) (inside hg ha' h.second hlt) e₂
    ((inside hg hb h.second hj).sub h₁.target)
    (mem_shadow.mpr ⟨(inside hg ha' h.first ha).sub h₁.witness, h₁.reduces⟩)
    (mem_shadow.mpr ⟨(inside hg ha' h.second hlt).sub h₂.witness, h₂.reduces⟩) ?_
  have c := Λ.cut hcom.mem s₀.end_mem (isOrdinal_aleph2In.subset_of_mem ha')
  have hg' := c.generic hg
  have hv := h₁.witness
  rw [CapturePairing.earlier, Λ.old_eq] at hv ⊢
  have hv' := (CaptureStages.lift (G := G) c h₁.name.isName).2
  have hw' := (CaptureStages.lift (G := G) c h₂.name.isName).2
  rw [← hv'] at hv
  rw [← hv', ← hw', ← s₀.eval hg' hcom ht h₁.name.isName]
  exact hc s₀ _ _ hcom _ hg' _ hv
    ((mem_genericSubmodel_iff _ hg'.one_mem).mpr ⟨_, ht, h₁.name.isName, rfl⟩)

/-- Images of an entry use the very same early cut and an image name.
The middle cut bounding the first target lies below the second index. -/
theorem read (hf : F ∈ s₀.K) (hf' : F ∈ s₀.N)
    (hi : Entry Λ s₀.end_mem f p s₀.i (apply F s₀.i))
    (hj : Entry Λ s₀.end_mem f p s₀.j (apply F s₀.j)) :
    ∃ q ∈ s₀.K, ∃ a ∈ s₀.K, ∃ b ∈ s₀.j, ∃ τ ∈ s₀.K,
      Entry Λ s₀.end_mem f p s₀.i (ZFSet.pair q (triple a b τ)) ∧
      Entry Λ s₀.end_mem f p s₀.j
        (ZFSet.pair (apply s₀.h q) (triple a (apply s₀.h b) (apply s₀.h τ))) := by
  have h := s₀.pair
  have hv' := hi
  obtain ⟨q, -, a, ha, b, hb, τ, -, he, -⟩ := hv'
  have hm := h.iso.model₁
  obtain ⟨hq, hh⟩ := hm.unpair (he ▸ model_apply hm hf h.left)
  obtain ⟨ha', hh'⟩ := hm.unpair hh
  obtain ⟨hb', ht⟩ := hm.unpair hh'
  have hv := map_apply h.iso hf h.left
  rw [h.fixed _ hf hf', h.map, he, h.iso.map_pair hq hh, triple, h.iso.map_pair ha' hh',
    h.iso.map_pair hb' ht, h.fixed _ ha' (h.same ha' ha)] at hv
  refine ⟨_, hq, _, ha', _, h.below _ hb' hb, _, ht, ?_, ?_⟩
  · rw [← he]
    exact hi
  rw [← hv] at hj
  exact hj

end Setup

/-- The terminal order has the chain condition even when the continuum
hypothesis fails in the horizontal extension. -/
theorem last (hx : Λ.Context X) (hc : CHIn M.carrier) (hd : Small Λ)
    (hd' : Λ.Continuous) (hc' : Compatible Λ X)
    {hκ : aleph2In M.carrier ∈ Λ.δ} (hg : IsGeneric (Λ.hor hκ) G) :
    HasKappaCC (Λ.world hg).carrier (Λ.order hg) (aleph2In M.carrier) := by
  apply chain _ (ccc_aleph2In_eq M _ (hx.ccc hκ) hg)
  rintro _ ⟨f, hm, hn, rfl⟩ hsep
  have hf : Name (Λ.hor hκ) f := ⟨hm, hn⟩
  obtain ⟨p, hp, hforced⟩ := force_separation hg hf hsep
  obtain ⟨I, hi, F, hF, hu, hv⟩ := selection hf (hg.subset hp)
  obtain ⟨s₀, h₁, h₂⟩ := setup hx hc hκ hd (pair_mem hi hF)
  have h := s₀.pair
  obtain ⟨hi₁, hf₁⟩ := h.iso.model₁.unpair h₁
  obtain ⟨hi₂, hf₂⟩ := h.iso.model₂.unpair h₂
  have hh := hu _ h.first (entry_exists hx hg h.first h.limit h.long hf (hsep.1 _ h.first) hp)
  have hh' := (h.iso.mem_iff h.left hi₁).mp hh
  rw [h.map, h.fixed _ hi₁ hi₂] at hh'
  obtain ⟨q, hq, a, ha, b, hb, τ, ht, hL, hR⟩ := s₀.read hf₁ hf₂ (hv _ hh) (hv _ hh')
  obtain ⟨hl, hai, hb₁, hl'⟩ := entry_read hf h.first hL
  obtain ⟨-, -, hb₂, hr'⟩ := entry_read hf h.second hR
  obtain ⟨r, hr, hrq, hrq'⟩ := s₀.horizontal hd' hl.mem_left hq
  obtain ⟨J, hj, hrj⟩ := exists_generic M (Λ.hor hκ) hr
  obtain ⟨ha₁, ht₁⟩ := hl' _ hj (hj.upward hrj hrq.mem_right hrq)
  obtain ⟨ha₂, ht₂⟩ := hr' _ hj (hj.upward hrj hrq'.mem_right hrq')
  exact (hforced J hj (hj.upward hrj hl.mem_right (hrq.trans hl))).2 _ h.first _ h.second h.lt
    (s₀.vertical hc' hj hai ha ht hb ht₁ ht₂)

/-- Both proper and terminal cuts, uniformly in the horizontal generic. -/
theorem chain_at (hx : Λ.Context X) (hc : CHIn M.carrier)
    (hκ : aleph2In M.carrier ∈ Λ.δ) (hd : Small Λ) (hd' : Λ.Continuous)
    (hc' : Compatible Λ X) {ha : a ∈ Λ.δ} (hs : a ⊆ aleph2In M.carrier)
    (hg : IsGeneric (Λ.hor ha) G) :
    HasKappaCC (Λ.world hg).carrier (Λ.order hg) (aleph2In M.carrier) := by
  rcases ((Λ.ord.mem ha).subset_iff_eq_or_mem isOrdinal_aleph2In).mp hs with rfl | h
  · exact last hx hc hd hd' hc' hg
  exact proper hx hc hκ hd hc' h hg

end TopologyByExample.Forcing.CapturePairing
