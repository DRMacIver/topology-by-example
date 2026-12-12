/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.AsphericalCW.Climb
public import TopologyByExample.OpenProblems.Solutions.AsphericalCW.Prism
public import TopologyByExample.OpenProblems.Solutions.AsphericalCW.Colors

/-!
# Local constancy sets of equivariant labels cannot cover a contractible space finitely

Apply the periodic cyclic operators to augmented cochains on lists of
points. A finite family of labels would let us climb from the constant
degree-zero cochain to one that vanishes locally. Contractibility lets
us descend again by taking primitives on successively smaller compact
sets. At the bottom we would have written one as the norm of a fixed
integral vector, which is impossible for a group of order greater than one.

The compact sets matter here. The contraction need not admit a single
subdivision of its time interval that works on the entire space.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.AsphericalCW

namespace Cyclic

variable {p : ℕ} {E : Type*} [AddAction (ZMod p) E]

/-- Turn any cochain into an equivariant one by translating the inputs of
its zeroth component. This operation fixes every equivariant cochain. -/
private def regular (f : List E → V p) (l : List E) (i : ZMod p) : ℤ :=
  f (l.map (-i +ᵥ ·)) 0

private theorem equiv_regular (f : List E → V p) : EquivC (regular f) := by
  intro k l
  ext i
  change f ((l.map (k +ᵥ ·)).map (-i +ᵥ ·)) 0 = f (l.map (-(i - k) +ᵥ ·)) 0
  rw [List.map_map]
  simp only [Function.comp_def, ← add_vadd, show -(i - k) = -i + k by abel]

private theorem cob_regular (f : List E → V p) (l : List E) (i : ZMod p) :
    cob (regular f) l i = cob f (l.map (-i +ᵥ ·)) 0 := by
  let ev (k : ZMod p) : V p →+ ℤ := ⟨⟨fun v ↦ v k, rfl⟩, fun _ _ ↦ rfl⟩
  change ev i (cob (regular f) l) = ev 0 (cob f (l.map (-i +ᵥ ·)))
  rw [cob_map, ← cob_hom, ← cob_hom]
  rfl

variable [NeZero p] [TopologicalSpace E] [ContinuousConstVAdd (ZMod p) E] [ContractibleSpace E]

private theorem equiv_primitive (K : Set E) (hK : IsCompact K) :
    ∃ L : Set E, IsCompact L ∧ ∀ f : List E → V p, EquivC f → Near L (cob f) →
      ∃ g : List E → V p, EquivC g ∧ Near K (f - cob g) := by
  let S := ⋃ i : ZMod p, (-i +ᵥ ·) '' K
  have hS : IsCompact S := isCompact_iUnion fun _ ↦ hK.image (continuous_const_vadd _)
  obtain ⟨L, hL, h⟩ := compact_primitive (V := V p) S hS
  refine ⟨L, hL, fun f hf hc ↦ ?_⟩
  obtain ⟨g, hg⟩ := h f hc
  refine ⟨regular g, equiv_regular g, fun x hx ↦ ?_⟩
  have hs (i : ZMod p) : -i +ᵥ x ∈ S :=
    mem_iUnion.mpr ⟨i, mem_image_of_mem _ hx⟩
  choose U hu he using fun i ↦ hg _ (hs i)
  refine ⟨⋂ i : ZMod p, (-i +ᵥ ·) ⁻¹' U i,
    iInter_mem.mpr (fun i ↦ (continuous_const_vadd (-i)).continuousAt (hu i)), ?_⟩
  intro l hl
  apply sub_eq_zero.mpr
  ext i
  rw [cob_regular, ← sub_eq_zero]
  have h' := he i (l.map (-i +ᵥ ·)) (by
    intro z hz
    obtain ⟨v, hv, rfl⟩ := List.mem_map.mp hz
    exact mem_iInter.mp (hl v hv) i)
  rw [Pi.sub_apply, hf] at h'
  have h0 := congrFun h' 0
  change f l (0 - -i) - cob g (l.map (-i +ᵥ ·)) 0 = 0 at h0
  simpa using h0

/-- Undo the marked splittings, retaining a local coboundary modulo the
current cyclic operator. -/
private theorem descend (cs : List (E → ZMod p))
    (hc : ∀ c ∈ cs, ∀ (k : ZMod p) e, c (k +ᵥ e) = k + c e)
    (b : Bool) (f : List E → V p) (hf : EquivC f) (hn : f [] = 0)
    (ho : ∀ l, op p (!b) (f l) = 0) (hd : ∀ l, cob f l = 0)
    (hl : Near univ (climb b f cs)) (K : Set E) (hK : IsCompact K) :
    ∃ t : List E → V p, EquivC t ∧ Near K (f - fun l ↦ op p b (cob t l)) := by
  induction cs generalizing b f K with
  | nil =>
    refine ⟨0, fun k l ↦ (map_zero (rot k)).symm, fun x _ ↦ ?_⟩
    obtain ⟨U, hu, h⟩ := hl x trivial
    refine ⟨U, hu, fun l hU ↦ ?_⟩
    change f l - op p b (cob (0 : List E → V p) l) = 0
    rw [cob_zero_apply, map_zero, sub_zero]
    exact h _ hU
  | cons c cs ih =>
    let g := divide b c f
    obtain ⟨hg, hgf, hgc, hgn, hgo, hgd⟩ := valid_step b f c hf hn ho hd
      (hc c List.mem_cons_self)
    obtain ⟨L, hL, h⟩ := equiv_primitive (p := p) K hK
    obtain ⟨t, ht, ht'⟩ := ih (fun d hm ↦ hc d (List.mem_cons_of_mem c hm)) (!b) (cob g)
      hgc hgn (by simpa using hgo) hgd hl L hL
    let a : List E → V p := fun l ↦ g l - op p (!b) (t l)
    have ha : EquivC a := by
      intro k l
      change g (l.map _) - op p (!b) (t (l.map _)) = rot k (g l - op p (!b) (t l))
      rw [ht, op_rot, map_sub, show g _ = _ from hg k l]
    have hcob : cob a = cob g - fun l ↦ op p (!b) (cob t l) := by
      funext l
      exact (cob_sub_apply g (fun m ↦ op p (!b) (t m)) l).trans
        (congrArg (cob g l - ·) (cob_hom _ t l))
    obtain ⟨s, hs, hs'⟩ := h a ha (hcob.symm ▸ ht')
    refine ⟨s, hs, fun x hx ↦ ?_⟩
    obtain ⟨U, hu, hU⟩ := hs' x hx
    refine ⟨U, hu, fun l hl' ↦ ?_⟩
    have he : g l - op p (!b) (t l) = cob s l := sub_eq_zero.mp (hU l hl')
    change f l - op p b (cob s l) = 0
    rw [← he, map_sub, show op p b (g l) = f l from hgf l,
      show op p b (op p (!b) (t l)) = 0 by simpa using op_op (!b) (t l)]
    simp

/-- On a contractible space there is no finite family of equivariant colourings
with at least one locally constant at each point. -/
theorem no_colors (hp : 1 < p) (cs : List (E → ZMod p))
    (hc : ∀ c ∈ cs, ∀ (k : ZMod p) e, c (k +ᵥ e) = k + c e)
    (hl : ∀ e : E, ∃ c ∈ cs, ∀ᶠ y in 𝓝 e, c y = c e) : False := by
  let x := Classical.arbitrary E
  obtain ⟨hf, hn, ho, hd⟩ := valid_start (E := E) (p := p)
  obtain ⟨t, ht, h⟩ := descend cs hc true (start p) hf hn ho hd
    (climb_near cs hl) {x} isCompact_singleton
  obtain ⟨U, hu, hU⟩ := h x rfl
  have he := hU [x] (by simpa using mem_of_mem_nhds hu)
  apply norm_ne_one hp (t []) (ht 1 []).symm
  simpa [start, sub_eq_zero] using (sub_eq_zero.mp he).symm

end Cyclic

end TopologyByExample.AsphericalCW
