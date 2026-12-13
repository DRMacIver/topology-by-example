/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
import TopologyByExample.OpenProblems.Solutions.TbeOp3455
import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Theorems.FortSpaces

/-!
# A Fort space that is not a closed continuous image of a topological group

An uncountable discrete space with its point at infinity answers all three cases of
Arhangel'skii and Tkachenko, *Topological Groups and Related Structures*, Open Problem 5.3.6
(p. 316), in the negative (TBE-OP-0659, TBE-OP-1128 and TBE-OP-1933).

Choose a lift of each isolated point. Closedness forces the lifts to admit a finite colouring
for each identity neighbourhood in which same-coloured lifts are close on both sides.
Applying Ramsey's theorem to the colourings associated to individual fibres gives a product
of three factors that would have to lie in two different fibres.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0659

open Set Filter Function Topology _root_.OnePoint ArhangelskiiTkachenkoGroups1

variable {D : Type*} [TopologicalSpace D] [DiscreteTopology D]

/-- A relation containing a neighbourhood of each diagonal point admits finitely many
centres among the lifts. Each lift is related to one such centre in both directions. -/
private theorem finite_centres {X : Type*} [TopologicalSpace X] {f : X → OnePoint D}
    (hf : Continuous f) (hc : IsClosedMap f) {s : D → X} (hs : ∀ i, f (s i) = ↑i)
    (R : X → X → Prop) (hR : ∀ g, {p : X × X | R p.1 p.2} ∈ 𝓝 (g, g)) :
    ∃ t : Set D, t.Finite ∧ ∀ i, ∃ j : t, R (s i) (s j) ∧ R (s j) (s i) := by
  let apart (i j : D) := ¬(R (s i) (s j) ∧ R (s j) (s i))
  obtain ⟨t, ht⟩ := zorn_subset {t : Set D | t.Pairwise apart} fun c hcs hchain ↦
    ⟨⋃₀ c, (pairwise_sUnion hchain.directedOn).2 (fun _ hu ↦ hcs hu),
      fun _ hu ↦ subset_sUnion_of_mem hu⟩
  have hpair : t.Pairwise apart := ht.1
  refine ⟨t, ?_, ?_⟩
  · -- A neighbourhood of any point meets at most one of these lifts. Even their
    -- closure cannot meet the fibre over infinity.
    have hinfty : ∞ ∉ f '' closure (s '' t) := by
      rintro ⟨g, hg, hfg⟩
      obtain ⟨U, ho, hU, hsq⟩ := exists_nhds_square (hR g)
      obtain ⟨_, hiU, i, hi, rfl⟩ := mem_closure_iff.1 hg U ho hU
      have hne : g ∈ f ⁻¹' ({(i : OnePoint D)}ᶜ) := by
        simpa only [mem_preimage, mem_compl_iff, mem_singleton_iff, hfg] using
          (OnePoint.coe_ne_infty i).symm
      obtain ⟨_, ⟨hjU, hjf⟩, j, hj, rfl⟩ := mem_closure_iff.1 hg _
        (ho.inter (isClosed_singleton.isOpen_compl.preimage hf)) ⟨hU, hne⟩
      have hij : i = j := by
        by_contra hij
        exact hpair hi hj hij ⟨hsq (a := (s i, s j)) ⟨hiU, hjU⟩,
          hsq (a := (s j, s i)) ⟨hjU, hiU⟩⟩
      exact hjf (show f (s j) = ↑i from hij ▸ hs i)
    have hfin := (hc _ isClosed_closure).isOpen_compl.mem_nhds hinfty
    rw [FortSpaces.nhds_infty_eq_cofinite, mem_sup, mem_map, mem_cofinite] at hfin
    exact hfin.1.subset fun i hi ↦ fun h ↦
      h ⟨s i, subset_closure (mem_image_of_mem s hi), hs i⟩
  · intro i
    by_contra! h
    have hi : i ∈ t := ht.mem_of_prop_insert (hpair.insert fun j hj _ ↦
      ⟨fun h' ↦ h ⟨j, hj⟩ h'.1 h'.2, fun h' ↦ h ⟨j, hj⟩ h'.2 h'.1⟩)
    have hii : R (s i) (s i) := mem_of_mem_nhds (hR (s i))
    exact h ⟨i, hi⟩ hii hii

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- The lifts are totally bounded for both group uniformities simultaneously. -/
private theorem finite_colouring {f : G → OnePoint D} (hf : Continuous f) (hc : IsClosedMap f)
    {s : D → G} (hs : ∀ i, f (s i) = ↑i) {V : Set G} (hV : V ∈ 𝓝 1) :
    ∃ (n : ℕ) (c : D → Fin n), ∀ i j, c i = c j →
      (s i)⁻¹ * s j ∈ V ∧ s i * (s j)⁻¹ ∈ V := by
  obtain ⟨W, hW, hmul⟩ := exists_nhds_one_split hV
  let R (x y : G) := x⁻¹ * y ∈ W ∧ x * y⁻¹ ∈ W
  have hR (g : G) : {p : G × G | R p.1 p.2} ∈ 𝓝 (g, g) := by
    exact inter_mem ((continuousAt_fst.inv.mul continuousAt_snd).preimage_mem_nhds (by simpa))
      ((continuousAt_fst.mul continuousAt_snd.inv).preimage_mem_nhds (by simpa))
  obtain ⟨t, ht, hcover⟩ := finite_centres hf hc hs R hR
  choose k hk using hcover
  let := ht.fintype
  refine ⟨_, fun i ↦ Fintype.equivFin t (k i), ?_⟩
  intro i j hij
  have he : k i = k j := (Fintype.equivFin t).injective hij
  have hi := (hk i).1
  rw [he] at hi
  have hj := (hk j).2
  exact ⟨by simpa only [mul_assoc, mul_inv_cancel_left] using hmul _ hi.1 _ hj.1,
    by simpa only [mul_assoc, inv_mul_cancel_left] using hmul _ hi.2 _ hj.2⟩

/-- If each point colours all the others with its own finite palette, there is a triangle
such that each of two vertices gives the same colour to the other two. -/
private theorem exists_triangle {ι : Type*} [Uncountable ι] {n : ι → ℕ}
    (c : ∀ i, ι → Fin (n i)) :
    ∃ a k b, a ≠ b ∧ c a k = c a b ∧ c b a = c b k := by
  obtain ⟨m, hm⟩ : ∃ m, {i | n i = m}.Infinite := by
    by_contra! h
    exact (not_countable_univ (α := ι)) ((countable_iUnion fun m ↦ (h m).countable).mono
      fun i _ ↦ mem_iUnion.2 ⟨n i, rfl⟩)
  let u := hm.natEmbedding _
  let e (p : ℕ) := (u p).val
  let d (p q : ℕ) : Fin m := Fin.cast (u p).property (c (e p) (e q))
  obtain ⟨φ, _, hφ, h⟩ := TbeOp3455.exists_strictMono_const fun p q ↦ (d p q, d q p)
  refine ⟨e (φ 0), e (φ 1), e (φ 2), ?_, ?_, ?_⟩
  · exact fun he ↦ (by decide : (0 : ℕ) ≠ 2) (hφ.injective (u.injective (Subtype.ext he)))
  · exact Fin.ext (congrArg (fun x ↦ x.1.val)
      ((h 0 1 (by decide)).trans (h 0 2 (by decide)).symm))
  · exact Fin.ext (congrArg (fun x ↦ x.2.val)
      ((h 0 2 (by decide)).trans (h 1 2 (by decide)).symm))

/-- No topological group maps continuously, closedly and surjectively onto the one-point
compactification of an uncountable discrete space. -/
theorem not_surjective_to_fort [Uncountable D] {f : G → OnePoint D} (hf : Continuous f)
    (hc : IsClosedMap f) : ¬Surjective f := by
  intro hsurj
  choose s hs using fun i : D ↦ hsurj (i : OnePoint D)
  have colours (i : D) : ∃ (m : ℕ) (c : D → Fin m), ∀ j k, c j = c k →
      f (s i * ((s j)⁻¹ * s k)) = ↑i ∧ f (s j * (s k)⁻¹ * s i) = ↑i := by
    have ho := (FortSpaces.isOpen_singleton_coe i).preimage hf
    have hV := (ho.preimage (continuous_const.mul continuous_id : Continuous (s i * ·))).inter
      (ho.preimage (continuous_id.mul continuous_const : Continuous (· * s i)))
    obtain ⟨m, c, h⟩ := finite_colouring hf hc hs (hV.mem_nhds (x := 1) (by simp [hs]))
    exact ⟨m, c, fun j k hjk ↦ ⟨(h j k hjk).1.1, (h j k hjk).2.2⟩⟩
  choose n c h using colours
  obtain ⟨a, k, b, hab, ha, hb⟩ := exists_triangle c
  have ha' := (h a k b ha).1
  have hb' := (h b a k hb).2
  rw [mul_assoc] at hb'
  exact hab (OnePoint.coe_injective (ha'.symm.trans hb'))

/-- The one-point compactification of the discrete reals refutes the Tychonoff case of
Open Problem 5.3.6 (TBE-OP-0659). -/
theorem not_at536TychonoffClosedImageOfGroup : ¬At536TychonoffClosedImageOfGroup := by
  intro h
  have : Uncountable (WithDiscreteTopology ℝ) := ⟨DiscreteReals.not_countable⟩
  obtain ⟨G, g, t, f, hg, _, hf, hc, hs⟩ :=
    h (OnePoint (WithDiscreteTopology ℝ)) inferInstance inferInstance
  exact not_surjective_to_fort hf hc hs

/-- The same Fort space refutes the regular case of Open Problem 5.3.6 (TBE-OP-1128). -/
theorem not_at536RegularClosedImageOfGroup : ¬At536RegularClosedImageOfGroup := by
  intro h
  apply not_at536TychonoffClosedImageOfGroup
  intro X t hn hX
  exact h X hn inferInstance inferInstance

/-- The same Fort space refutes the Hausdorff case of Open Problem 5.3.6 (TBE-OP-1933). -/
theorem not_at536HausdorffClosedImageOfGroup : ¬At536HausdorffClosedImageOfGroup := by
  intro h
  apply not_at536RegularClosedImageOfGroup
  intro X t hn hr hX
  exact h X hn inferInstance

end TopologyByExample.OpenProblems.Solutions.TbeOp0659
