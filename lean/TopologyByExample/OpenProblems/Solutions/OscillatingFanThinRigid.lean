/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

import all TopologyByExample.OpenProblems.Solutions.OscillatingFanMarkers
import all TopologyByExample.OpenProblems.Solutions.OscillatingFanPlacement
public import TopologyByExample.OpenProblems.Solutions.OscillatingFanThin
public import TopologyByExample.OpenProblems.Solutions.OscillatingFanRays

/-!
# Preserving rigidity under a further dimension reduction

Remove the product of two exceptional sets, placing the markers away from
the first one. A dense family of full copies forces each clopen cut to respect
the old quasicomponents on every surviving slice.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace Function
open TopologyByExample.MarkerTree TopologyByExample.MarkerSpace

namespace TopologyByExample.OpenProblems.Solutions.OscillatingFan

noncomputable section

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private theorem dense_q {S : Set (X × Y)} {P : Set Y} (hd : Dense P)
    (ht : ∀ x, ∀ y ∈ P, (x, y) ∈ S) {x z : S} (he : x.val.2 = z.val.2)
    (hq : z.val.1 ∈ qclass x.val.1) : z ∈ qclass x := by
  intro U hu hx
  by_contra hz
  obtain ⟨A, ha, hA⟩ := isOpen_induced_iff.mp hu.isOpen
  obtain ⟨B, hb, hB⟩ := isOpen_induced_iff.mp hu.isClosed.isOpen_compl
  have h₁ : x.val ∈ A := show x ∈ Subtype.val ⁻¹' A by rwa [hA]
  have h₂ : z.val ∈ B := show z ∈ Subtype.val ⁻¹' B by rwa [hB]
  have h₃ : (z.val.1, x.val.2) ∈ B := by rw [he]; exact h₂
  obtain ⟨w, hw, hwa, hwb⟩ := hd.exists_mem_open
    ((ha.preimage ((continuous_const (y := x.val.1)).prodMk continuous_id)).inter
      (hb.preimage ((continuous_const (y := z.val.1)).prodMk continuous_id)))
    ⟨x.val.2, h₁, h₃⟩
  let f (a : X) : S := ⟨(a, w), ht _ w hw⟩
  have hf : Continuous f := (continuous_id.prodMk continuous_const).subtype_mk _
  have h₄ : f x.val.1 ∈ Subtype.val ⁻¹' A := hwa
  have h₅ : f z.val.1 ∈ Subtype.val ⁻¹' B := hwb
  rw [hA] at h₄
  rw [hB] at h₅
  exact h₅ (map_qclass hf hq _ hu h₄)

variable {V : Type} [NormedAddCommGroup V] {D : Data V} {M : Marking D} {c : Branch → X}

private theorem thin_rigid [T2Space X] {R : Set (X × D.carrier)} (hs : R ⊆ marked M c)
    (hp : Placed M c) (hall : ∀ i p, (sheet M c i p).val ∈ R)
    (htip : ∀ x : R, Spot x → ∃ i, x.val.2 ∈ tips M i) : RigidSpace R := by
  let f : R → marked M c := Set.inclusion hs
  have hf : IsEmbedding f := IsEmbedding.inclusion hs
  have hsp (x : R) (i) (hx : x.val.2 ∈ tips M i) : Spot x := by
    obtain ⟨O, ho, hm, hi⟩ := tip_spot (x := f x) (i := i) hx
    exact ⟨f ⁻¹' O, ho.preimage hf.continuous, hm,
      fun y hy hq ↦ hf.injective (hi _ hy (map_qclass hf.continuous hq))⟩
  have hq (x y : R) (i) (hx : x.val.2 ∈ tips M i) (hy : y.val.2 ∈ tips M i) :
      y ∈ qclass x := by
    let e (p : D.piece (node i)) : R := ⟨(sheet M c i p).val, hall i p⟩
    have he : Continuous e := ((sheet_cont M c i).subtypeVal).subtype_mk _
    have ha (z : R) (hz : z.val.2 ∈ tips M i) :
        e (D.coordMap (node i) z.val.2) = z :=
      Subtype.ext (Prod.ext (hs z.property i hz).symm
        (Subtype.ext (M.eq_vec_of_mem_M hz.1).symm))
    intro U hu hxU
    have h := M.insep (node i) (D.coordMap _ x.val.2) (D.coordMap _ y.val.2)
      hx.1.2 hy.1.2 _ (hu.preimage he) (by simpa [ha x hx] using hxU)
    simpa [ha y hy] using h
  have hsize (x : R) (i) (hx : x.val.2 ∈ tips M i) : (spots x).ncard + 1 = M.m (node i) := by
    let π := pr M c ∘ f
    have he : π '' spots x = tips M i := by
      ext w
      constructor
      · rintro ⟨y, ⟨hy, hs⟩, rfl⟩
        obtain ⟨j, hj⟩ := htip y hs
        have h := map_qclass ((pr_cont M c).comp hf.continuous) hy
        change y.val.2 ∈ qclass x.val.2 at h
        rw [M.qclass_eq_marker hx.1] at h
        obtain rfl := node_inj (M.eq_of_mem_M h hj.1)
        exact hj
      · intro h
        let u := D.coordMap (node i) w
        have hm : (c i, w) ∈ R := by
          have he : (sheet M c i u).val = (c i, w) :=
            Prod.ext rfl (Subtype.ext (M.eq_vec_of_mem_M h.1).symm)
          rw [← he]
          exact hall i u
        exact ⟨⟨_, hm⟩, ⟨hq x _ i hx h, hsp _ i h⟩, rfl⟩
    have hi : InjOn π (spots x) := by
      intro y hy z _ h
      obtain ⟨j, hj⟩ := htip y hy.2
      change y.val.2 = z.val.2 at h
      exact Subtype.ext (Prod.ext ((hs y.property j hj).trans
        (hs z.property j (h ▸ hj)).symm) h)
    rw [← hi.ncard_image, he, tips_count]
  refine ⟨fun g ↦ Homeomorph.ext fun x ↦ ?_⟩
  change g x = x
  by_contra hn
  obtain ⟨A, B, ha, hb, hxa, hgb, hd⟩ := t2_separation (Ne.symm hn)
  obtain ⟨U, hu, he⟩ := isOpen_induced_iff.mp (ha.inter (hb.preimage g.continuous))
  obtain ⟨i, hi⟩ := hp U hu ⟨x.val, show x ∈ Subtype.val ⁻¹' U by rw [he]; exact ⟨hxa, hgb⟩⟩
  obtain ⟨w, hw⟩ := tips_ne M i
  let y : R := ⟨_, hall i (D.coordMap (node i) w)⟩
  have hy : y.val.2 ∈ tips M i :=
    (show w = y.val.2 from Subtype.ext (M.eq_vec_of_mem_M hw.1)) ▸ hw
  obtain ⟨j, hj⟩ := htip (g y) (spot_map g (hsp y i hy))
  have heq : M.m (node j) = M.m (node i) := by
    rw [← hsize _ j hj, ← hsize _ i hy, ← spots_map, ncard_image_of_injective _ g.injective]
  have hji : j = i := node_inj (M.m_injective _ _ _ _ heq)
  subst j
  have hm {z : R} (hz : z.val.2 ∈ tips M i) : z ∈ A ∩ g ⁻¹' B := by
    rw [← he]
    have h := hi _ hz
    rw [← hs z.property i hz] at h
    exact h
  exact disjoint_left.mp hd (hm (z := g y) hj).1 (hm (z := y) hy).2

/-- A one-dimensional rigid thinning with a dense family of intact copies. -/
public theorem thin_one [PolishSpace X] [Nonempty X] {B : Set X} (hb : Split B)
    (hq : ∀ x : X, ∀ U : Set X, IsOpen U → x ∈ U → ∃ y ≠ x, y ∉ B ∧ y ∈ U ∧ y ∈ qclass x) :
    ∃ (S : Set (X × W ℕ)) (P : Set (W ℕ)), IsGδ S ∧ RigidSpace S ∧ Dense P ∧
      (∀ x, ∀ w ∈ P, (x, w) ∈ S) ∧
      ∃ U V : Set S, U ∪ V = univ ∧ ZeroDimensionalSpace U ∧ ZeroDimensionalSpace V := by
  let M := marking ℕ
  have : PolishSpace (W ℕ) := by
    have := (isGδ_W ℕ).isCompletelyMetrizableSpace
    exact ⟨⟩
  obtain ⟨C, hc, hd⟩ := tree_split
  have hg : IsGδ (plain M) := by
    have he : plain M = ⋂ i, (tips M i)ᶜ := by ext; simp [plain]
    rw [he]
    exact IsGδ.iInter_of_isOpen fun i ↦
      (show (tips M i).Finite from (fin_marker M i).sdiff).isClosed.isOpen_compl
  let P := plain M ∩ Cᶜ
  have hP : Dense P := Dense.inter_of_Gδ hg hc.good (plain_dense M) hd
  have hB : Dense Bᶜ := by
    intro x
    refine mem_closure_iff.mpr fun U hu hx ↦ ?_
    obtain ⟨y, -, hy, hm, -⟩ := hq x U hu hx
    exact ⟨y, hm, hy⟩
  have : Nonempty (Bᶜ : Set X) := hB.nonempty.to_subtype
  obtain ⟨a, ha⟩ := placement (X := (Bᶜ : Set X)) M
  let c : Branch → X := fun i ↦ (a i).val
  have hp : Placed M c := by
    rintro U hu ⟨⟨x, w⟩, hx⟩
    obtain ⟨z, hz, hzu⟩ := hB.exists_mem_open
      (hu.preimage (continuous_id.prodMk (continuous_const (y := w)))) ⟨x, hx⟩
    obtain ⟨i, hi⟩ := ha _
      (hu.preimage ((continuous_subtypeVal.comp continuous_fst).prodMk continuous_snd))
      ⟨(⟨z, hz⟩, w), hzu⟩
    exact ⟨i, hi⟩
  let R := marked M c ∩ {x : X × W ℕ | x.1 ∉ B ∨ x.2 ∉ C}
  have ht : ∀ x, ∀ w ∈ P, (x, w) ∈ R := fun _ _ hw ↦
    ⟨fun i hi ↦ (hw.1 i hi).elim, Or.inr hw.2⟩
  refine ⟨R, P, (marked_gdelta M c).inter ((hb.good.preimage continuous_fst).union
    (hc.good.preimage continuous_snd)), thin_rigid inter_subset_left hp ?_ ?_, hP, ht,
    split_cover hb hc fun _ h ↦ h.2⟩
  · exact fun i p ↦ ⟨(sheet M c i p).property, Or.inl (a i).property⟩
  · intro x hx
    by_contra! hn
    obtain ⟨O, ho, hxo, hs⟩ := hx
    obtain ⟨T, ho, he⟩ := isOpen_induced_iff.mp ho
    obtain ⟨z, hz, hzb, hzt, hzq⟩ := hq x.val.1 _
      (ho.preimage (continuous_id.prodMk (continuous_const (y := x.val.2))))
      (show x ∈ Subtype.val ⁻¹' T by rwa [he])
    let y : R := ⟨(z, x.val.2), ⟨fun i hi ↦ (hn i hi).elim, Or.inl hzb⟩⟩
    have hy : y ∈ O := by rw [← he]; exact hzt
    exact hz (congrArg (fun v : R ↦ v.val.1) (hs _ hy (dense_q hP ht rfl hzq)))

end

end TopologyByExample.OpenProblems.Solutions.OscillatingFan
