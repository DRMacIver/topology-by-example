/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
import Mathlib.Topology.PartitionOfUnity
import TopologyByExample.OpenProblems.Resolved.NerveExtension
import TopologyByExample.OpenProblems.Resolved.PolyhedronCovers

/-!
# Approximative selections on locally finite polyhedra

Let `P` be a locally finite polyhedron with a uniformity, let `Y` be a uniform space, and let `Φ`
be an upper semicontinuous map with nonempty infinitely proximally connected values in `Y`. Then `Φ`
is approachable: for all entourages `U` and `V` there is a continuous map `s : P → Y` such that
every point `(x, s x)` is close to a point of the graph of `Φ`. This answers a question of
H. Ben-El-Mechaiekh and F. B. Saidi, *On the continuous approximation of upper semicontinuous
set-valued maps*, Questions Answers Gen. Topology 31 (2013).

A system is a set of pairs `(C, G)` of open sets such that `Φ x ⊆ G` for all `x` in `C` and such
that the first members cover `P`. Since `P` is paracompact, every system has a refinement such that
all the pairs of the refinement whose first members contain a given point lie in one pair `(C, G)`
of the system, in such a way that maps of the boundary of a simplex into the second members extend
to maps of the simplex into `G`. This gives a sequence of systems, and it remains to choose a
locally finite cover of `P` and to define `s` by induction on the skeletons of its nerve. The
dimension of the nerve may be infinite. This does no harm, because the multiplicity of the cover
near a given vertex of `P` is bounded by a number which is known before the systems are chosen, so
that the induction can use a later system the larger this number is.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Uniformity

namespace TopologyByExample.OpenProblems.Resolved.DugundjiPolyhedra

open QagtPartQ2 NerveExtension

section

variable {P Y : Type} [TopologicalSpace P] [TopologicalSpace Y]

private def IsSystem (Φ : P → Set Y) (𝒟 : Set (Set P × Set Y)) : Prop :=
  (∀ c ∈ 𝒟, IsOpen c.1 ∧ IsOpen c.2 ∧ ∀ x ∈ c.1, Φ x ⊆ c.2) ∧ ∀ p, ∃ c ∈ 𝒟, p ∈ c.1

private def Fine (𝒟 𝒟' : Set (Set P × Set Y)) : Prop :=
  ∀ q, ∃ c ∈ 𝒟, ∃ W ⊆ c.2, Ext W c.2 ∧ ∀ d ∈ 𝒟', q ∈ d.1 → d.1 ⊆ c.1 ∧ d.2 ⊆ W

private theorem exists_fine [ParacompactSpace P] [T2Space P] {Φ : P → Set Y} (hΦ : IsUscMulti Φ)
    (hΦ' : ∀ x, IsInfinitelyProximallyConnected (Φ x)) {𝒟 : Set (Set P × Set Y)}
    (h𝒟 : IsSystem Φ 𝒟) : ∃ 𝒟', IsSystem Φ 𝒟' ∧ Fine 𝒟 𝒟' := by
  choose c hc hxc using h𝒟.2
  have h1 (x : P) := hΦ' x (c x).2 (h𝒟.1 _ (hc x)).2.1 ((h𝒟.1 _ (hc x)).2.2 x (hxc x))
  choose W hW hΦW hWc hext using h1
  let O (x : P) : Set P := (c x).1 ∩ {y | Φ y ⊆ W x}
  have hO (x : P) : IsOpen (O x) := (h𝒟.1 _ (hc x)).1.inter (hΦ _ (hW x))
  obtain ⟨N, hN, hNc, hNf, hNO⟩ := precise_refinement O hO
    (iUnion_eq_univ_iff.mpr fun x => ⟨x, hxc x, hΦW x⟩)
  obtain ⟨F, hFc, hF, hFN⟩ := exists_iUnion_eq_closed_subset hN (fun x => hNf.point_finite x) hNc
  let D (q : P) : Set P × Set Y :=
    ((⋂ x ∈ {x | q ∈ F x}, N x) ∩ (⋃ x : {x // q ∉ F x}, F x)ᶜ, ⋂ x ∈ {x | q ∈ F x}, W x)
  have hfin (q : P) : {x | q ∈ F x}.Finite := (hNf.point_finite q).subset fun x hx => hFN x hx
  have hD {q y x : P} (hy : y ∈ (D q).1) (hx : y ∈ F x) : q ∈ F x :=
    by_contra fun h => hy.2 (mem_iUnion.mpr ⟨⟨x, h⟩, hx⟩)
  refine ⟨range D, ⟨?_, fun p => ⟨D p, mem_range_self p, ?_⟩⟩, fun q => ?_⟩
  · rintro _ ⟨q, rfl⟩
    refine ⟨((hfin q).isOpen_biInter fun x _ => hN x).inter ?_,
      (hfin q).isOpen_biInter fun x _ => hW x, fun y hy => ?_⟩
    · exact (((hNf.subset hFN).comp_injective Subtype.val_injective).isClosed_iUnion
        fun x => hF x.val).isOpen_compl
    · exact subset_iInter₂ fun x hx => (hNO x (mem_iInter₂.mp hy.1 x hx)).2
  · refine ⟨mem_iInter₂.mpr fun x hx => hFN x hx, fun h => ?_⟩
    obtain ⟨x, hx⟩ := mem_iUnion.mp h
    exact x.property hx
  · obtain ⟨x, hx⟩ := iUnion_eq_univ_iff.mp hFc q
    refine ⟨c x, hc x, W x, hWc x, hext x, ?_⟩
    rintro _ ⟨p, rfl⟩ hq
    have hp : p ∈ F x := hD hq hx
    exact ⟨fun y hy => (hNO x (mem_iInter₂.mp hy.1 x hp)).1, biInter_subset_of_mem hp⟩

private theorem exists_systems [ParacompactSpace P] [T2Space P] {Φ : P → Set Y}
    (hΦ : IsUscMulti Φ) (hΦ' : ∀ x, IsInfinitelyProximallyConnected (Φ x))
    {𝒟₀ : Set (Set P × Set Y)} (h𝒟 : IsSystem Φ 𝒟₀) :
    ∃ 𝒟 : ℕ → Set (Set P × Set Y), (∀ n, IsSystem Φ (𝒟 n)) ∧
      (∀ n, ∀ d ∈ 𝒟 n, ∀ q ∈ d.1, ∃ c ∈ 𝒟₀, q ∈ c.1 ∧ d.2 ⊆ c.2) ∧
      ∀ n, Fine (𝒟 n) (⋃ k > n, 𝒟 k) := by
  choose S hS hS' using fun 𝒟 : {𝒟 : Set (Set P × Set Y) // IsSystem Φ 𝒟} =>
    exists_fine hΦ hΦ' 𝒟.property
  let D : ℕ → {𝒟 : Set (Set P × Set Y) // IsSystem Φ 𝒟} :=
    Nat.rec ⟨𝒟₀, h𝒟⟩ fun _ 𝒟 => ⟨S 𝒟, hS 𝒟⟩
  have hfine (n : ℕ) : Fine (D n).val (D (n + 1)).val := hS' (D n)
  have hmono (n m : ℕ) : ∀ d ∈ (D (n + m)).val, ∀ q ∈ d.1,
      ∃ c ∈ (D n).val, q ∈ c.1 ∧ d.1 ⊆ c.1 ∧ d.2 ⊆ c.2 := by
    induction m with
    | zero => exact fun d hd q hq => ⟨d, hd, hq, subset_rfl, subset_rfl⟩
    | succ m ih =>
      intro d hd q hq
      obtain ⟨c, hc, W, hW, -, h⟩ := hfine (n + m) q
      obtain ⟨h1, h2⟩ := h d hd hq
      obtain ⟨c', hc', h3, h4, h5⟩ := ih c hc q (h1 hq)
      exact ⟨c', hc', h3, h1.trans h4, (h2.trans hW).trans h5⟩
  refine ⟨fun n => (D n).val, fun n => (D n).property, fun n d hd q hq => ?_, fun n q => ?_⟩
  · obtain ⟨c, hc, h1, -, h2⟩ := hmono 0 n d (by rwa [Nat.zero_add]) q hq
    exact ⟨c, hc, h1, h2⟩
  · obtain ⟨c, hc, W, hW, hext, h⟩ := hfine n q
    refine ⟨c, hc, W, hW, hext, fun d hd hq => ?_⟩
    obtain ⟨k, hk, hd⟩ := mem_iUnion₂.mp hd
    obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_lt hk
    obtain ⟨d', hd', h1, h2, h3⟩ := hmono (n + 1) m d (by
      rwa [show n + 1 + m = n + m + 1 by lia]) q hq
    obtain ⟨h4, h5⟩ := h d' hd' h1
    exact ⟨h2.trans h4, h3.trans h5⟩

private theorem paracompactSpace (hP : IsLocallyFinitePolyhedron P) : ParacompactSpace P := by
  obtain ⟨V, b, h⟩ := PolyhedronCovers.exists_cover hP
  refine ⟨fun α s hs hs' => ?_⟩
  obtain ⟨J, l, W, h1, h2, h3, h4, -⟩ := h (fun _ => range s)
    (by rintro _ _ ⟨a, rfl⟩; exact hs a) fun _ p => by
      obtain ⟨a, ha⟩ := iUnion_eq_univ_iff.mp hs' p
      exact ⟨s a, mem_range_self a, ha⟩
  refine ⟨{j // (W j).Nonempty}, fun j => W j, fun j => h1 j, iUnion_eq_univ_iff.mpr fun p => ?_,
    h3.comp_injective Subtype.val_injective, fun j => ?_⟩
  · obtain ⟨j, hj⟩ := h2 p
    exact ⟨⟨j, p, hj⟩, hj⟩
  · obtain ⟨_, ⟨a, rfl⟩, ha⟩ := h4 j j.property
    exact ⟨a, ha⟩

/-- Selections which are subordinate to a given system. -/
private theorem exists_selection [T2Space P] (hP : IsLocallyFinitePolyhedron P) {Φ : P → Set Y}
    (hΦ : IsUscMulti Φ) (hΦ' : ∀ x, IsInfinitelyProximallyConnected (Φ x))
    (hne : ∀ x, (Φ x).Nonempty) {𝒟₀ : Set (Set P × Set Y)} (h𝒟 : IsSystem Φ 𝒟₀) :
    ∃ s : P → Y, Continuous s ∧ ∀ x, ∃ c ∈ 𝒟₀, x ∈ c.1 ∧ s x ∈ c.2 := by
  classical
  rcases isEmpty_or_nonempty P with hP0 | ⟨⟨p₀⟩⟩
  · exact ⟨isEmptyElim, continuous_of_const fun x => isEmptyElim x, isEmptyElim⟩
  have : Nonempty Y := (hne p₀).to_type
  have := paracompactSpace hP
  obtain ⟨𝒟, h𝒟1, h𝒟2, h𝒟3⟩ := exists_systems hΦ hΦ' h𝒟
  obtain ⟨V, b, h⟩ := PolyhedronCovers.exists_cover hP
  obtain ⟨J, l, W, hW, hWc, hWf, hWA, hWb⟩ := h (fun v => Prod.fst '' 𝒟 (b v - 1))
    (by rintro v _ ⟨c, hc, rfl⟩; exact ((h𝒟1 _).1 c hc).1) fun v p => by
      obtain ⟨c, hc, hp⟩ := (h𝒟1 (b v - 1)).2 p
      exact ⟨c.1, mem_image_of_mem _ hc, hp⟩
  let 𝒩 : Set (Finset J) := {σ | ∃ q, ∀ j ∈ σ, q ∈ W j}
  let Q (σ : Finset J) (G : Set Y) : Prop := ∃ i ∈ σ, ∃ k, b (l i) - σ.card ≤ k ∧
    ∃ c ∈ 𝒟 k, c.2 = G ∧ ∀ y, (∀ j ∈ σ, y ∈ W j) → y ∈ c.1
  obtain ⟨h, hh⟩ := exists_map 𝒩 Q (fun σ ⟨q, hq⟩ τ hτ => ⟨q, fun j hj => hq j (hτ hj)⟩)
    (fun j ⟨q, hq⟩ => by
      have hq := hq j (Finset.mem_singleton_self j)
      obtain ⟨_, ⟨c, hc, rfl⟩, hc'⟩ := hWA j ⟨q, hq⟩
      refine ⟨c.2, ⟨j, Finset.mem_singleton_self j, _, ?_, c, hc, rfl, fun y hy =>
        hc' (hy j (Finset.mem_singleton_self j))⟩, ?_⟩
      · rw [Finset.card_singleton]
      · exact (hne q).mono (((h𝒟1 _).1 c hc).2.2 q (hc' hq)))
    fun σ ⟨q, hq⟩ hσ G hG => by
      obtain ⟨i₀, hi₀, hmin⟩ := σ.exists_min_image (fun i => b (l i))
        (Finset.card_pos.mp (by lia))
      have hle := hWb σ q hq i₀ hi₀
      obtain ⟨c, hc, W', hW', hext, hd⟩ := h𝒟3 (b (l i₀) - σ.card) q
      have key (j : J) (hj : j ∈ σ) : G j ⊆ W' ∧ ∀ y, (∀ j ∈ σ, y ∈ W j) → y ∈ c.1 := by
        have h1 := Finset.card_erase_add_one hj
        obtain ⟨i, hi, k, hk, d, hdk, hdG, hdW⟩ := hG (σ.erase j) (σ.erase_subset j) j hj
          (σ.notMem_erase j) h1
        have h2 := hmin i (Finset.mem_of_mem_erase hi)
        have h3 := hd d (mem_iUnion₂.mpr ⟨k, by lia, hdk⟩)
          (hdW q fun i hi => hq i (Finset.mem_of_mem_erase hi))
        exact ⟨hdG ▸ h3.2, fun y hy => h3.1 (hdW y fun i hi =>
          hy i (Finset.mem_of_mem_erase hi))⟩
      exact ⟨W', c.2, ⟨i₀, hi₀, _, le_rfl, c, hc, rfl, (key i₀ hi₀).2⟩, fun j hj => (key j hj).1,
        hext⟩
  obtain ⟨f, hf⟩ := PartitionOfUnity.exists_isSubordinate isClosed_univ W hW
    fun p _ => mem_iUnion.mpr (hWc p)
  let L (x : P) : J → ℝ := fun j => f j x
  have hL : Continuous L := continuous_pi fun j => (f j).continuous
  have hLS {x : P} {τ : Finset J} (h : ∀ j ∉ τ, f j x = 0) : L x ∈ Simp τ := by
    refine ⟨fun j => f.nonneg j x, h, ?_⟩
    rw [← f.sum_eq_one (mem_univ x)]
    exact (finsum_eq_sum_of_support_subset _ fun j hj => by_contra fun h' => hj (h j h')).symm
  let S (x : P) : Finset J := (f.locallyFinite.point_finite x).toFinset
  have hS {x : P} {j : J} : j ∈ S x ↔ f j x ≠ 0 := by simp [S]
  have hSt {x : P} {j : J} (hj : j ∈ S x) : x ∈ tsupport (f j) := subset_tsupport _ (hS.mp hj)
  have hS0 {x : P} (j : J) (hj : j ∉ S x) : f j x = 0 := not_not.mp fun h => hj (hS.mpr h)
  have hSN (x : P) : S x ∈ 𝒩 := ⟨x, fun j hj => hf j (hSt hj)⟩
  have hSne (x : P) : (S x).Nonempty := by
    by_contra! h
    have := (hLS (x := x) hS0).2.2
    simp [h] at this
  refine ⟨fun x => h (L x), ?_, fun x => ?_⟩
  · let R (τ : {τ // τ ∈ 𝒩 ∧ τ.Nonempty}) : Set P :=
      {x | ∀ j ∉ τ.val, f j x = 0} ∩ ⋂ j ∈ τ.val, tsupport (f j)
    refine LocallyFinite.continuous (f := R) (fun x => ?_) (iUnion_eq_univ_iff.mpr fun x =>
      ⟨⟨S x, hSN x, hSne x⟩, hS0, mem_iInter₂.mpr fun j hj => hSt hj⟩) (fun τ => ?_) fun τ => ?_
    · obtain ⟨O, hO, hfin⟩ := f.locallyFinite.closure x
      refine ⟨O, hO, ?_⟩
      refine Finite.of_finite_image (f := Subtype.val) (hfin.toFinset.powerset.finite_toSet.subset
        ?_) Subtype.val_injective.injOn
      rintro _ ⟨τ, ⟨y, hy, hyO⟩, rfl⟩
      refine Finset.mem_coe.mpr (Finset.mem_powerset.mpr fun j hj => ?_)
      exact hfin.mem_toFinset.mpr ⟨y, mem_iInter₂.mp hy.2 j hj, hyO⟩
    · refine IsClosed.inter ?_ (isClosed_biInter fun j _ => isClosed_tsupport _)
      simp only [ofPred_forall]
      exact isClosed_iInter fun j => isClosed_iInter fun _ =>
        isClosed_eq (f j).continuous continuous_const
    · exact (hh τ.val τ.property.1 τ.property.2).1.comp hL.continuousOn fun x hx => hLS hx.1
  · obtain ⟨-, G, ⟨i, -, k, -, c, hc, rfl, hcW⟩, hG⟩ := hh (S x) (hSN x) (hSne x)
    obtain ⟨c', hc', h1, h2⟩ := h𝒟2 k c hc x (hcW x fun j hj => hf j (hSt hj))
    exact ⟨c', hc', h1, h2 (hG (hLS hS0))⟩

end

/-- Upper semicontinuous maps with nonempty infinitely proximally connected values on locally finite
polyhedra are approachable. -/
theorem op4354 : BenElMechaiekhSaidiDugundjiLocallyFinitePolyhedronApproachable := by
  intro P Y _ _ hP2 _ hP Φ hΦ hΦ' U V hU hV
  let G (x : P) : Set Y := interior (entourageBall V (Φ x))
  let C (x : P) : Set P := interior {y | (y, x) ∈ U} ∩ {y | Φ y ⊆ G x}
  have hG (x : P) : Φ x ⊆ G x := fun a ha => mem_interior_iff_mem_nhds.mpr
    (Filter.mem_of_superset (mem_nhds_left a hV) fun y hy => ⟨a, ha, hy⟩)
  obtain ⟨s, hs, h⟩ := exists_selection hP hΦ (fun x => (hΦ' x).2) (fun x => (hΦ' x).1)
    (𝒟₀ := range fun x => (C x, G x)) (by
      refine ⟨?_, fun p => ⟨_, mem_range_self p, ?_, hG p⟩⟩
      · rintro _ ⟨x, rfl⟩
        exact ⟨isOpen_interior.inter (hΦ _ isOpen_interior), isOpen_interior, fun y hy => hy.2⟩
      · exact mem_interior_iff_mem_nhds.mpr (mem_nhds_right p hU))
  refine ⟨s, hs, fun x => ?_⟩
  obtain ⟨_, ⟨x', rfl⟩, h1, h2⟩ := h x
  have h3 : x ∈ {y | (y, x') ∈ U} := interior_subset h1.1
  exact ⟨x', h3, interior_subset h2⟩

end TopologyByExample.OpenProblems.Resolved.DugundjiPolyhedra
