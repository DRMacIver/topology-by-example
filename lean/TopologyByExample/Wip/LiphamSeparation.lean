/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.SharpBouquet

/-!
# Separation axioms of port bouquets and product-collar bouquets

Let `Y` be a space with a set `P` of ports all of whose subsets are closed, and let `B` be a
space. The port bouquet `PortBouquet.Space B p` and the product-collar bouquet
`SharpBouquet.Space B p₀ p₁ false` attach a copy of `Y` at every point of `B`. We show that both
constructions are Hausdorff, regular or completely regular as soon as `B` and `Y` are.

For the port bouquet, whose topology is final for the copies and the fibre, every set and every
function is tested piece by piece: closed neighbourhoods are unions of closed neighbourhoods
chosen in each copy, and separating functions are glued from functions chosen in each copy. For
the product-collar bouquet, closed neighbourhoods of base points are closures of collars,
closed neighbourhoods of shared ports are tubes over closed sets, and separating functions are
products of functions on the fibre and on the model near a base point.

## Main declarations

* `TopologyByExample.PortBouquet.t2Space`, `.regularSpace`, `.completelyRegularSpace`.
* `TopologyByExample.PortBouquet.not_isCountablyGenerated_nhds_shared`,
  `.not_homogeneousSpace`: over an infinite fibre the shared ports are not first countable.
* `TopologyByExample.SharpBouquet.regularSpace`, `.completelyRegularSpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology Filter Function unitInterval

namespace TopologyByExample

theorem isClosed_setOf_and {X : Type*} [TopologicalSpace X] {c : Prop} {K : Set X}
    (hK : IsClosed K) : IsClosed {x | c ∧ x ∈ K} := by
  by_cases hc : c
  · simpa [hc] using hK
  · simp [hc]

theorem isOpen_setOf_and {X : Type*} [TopologicalSpace X] {c : Prop} {K : Set X}
    (hK : IsOpen K) : IsOpen {x | c ∧ x ∈ K} := by
  by_cases hc : c
  · simpa [hc] using hK
  · simp [hc]

namespace PortBouquet

section Carrier

variable {Y : Type*} {P : Set Y} (B : Type*) (p : P)

theorem Other.ext_val {q r : Other p} (h : q.point.val = r.point.val) : q = r := by
  obtain ⟨q, hq⟩ := q
  obtain ⟨r, hr⟩ := r
  obtain rfl : q = r := Subtype.ext h
  rfl

/-- A point of a copy lies at the attaching port, at a shared port or off the ports. -/
theorem copy_cases (e : B) (y : Y) :
    (y = p.val ∧ copy B p e y = base B p e) ∨
    (∃ q : Other p, y = q.point.val ∧ copy B p e y = shared B p q) ∨
    (∃ h : y ∉ P, copy B p e y = PortAdjunction.bulk e ⟨y, h⟩) := by
  by_cases hy : y ∈ P
  · by_cases hyp : y = p.val
    · subst hyp
      exact Or.inl ⟨rfl, copy_base B p e⟩
    · let q : Other p := ⟨⟨y, hy⟩, fun h ↦ hyp (congrArg Subtype.val h)⟩
      exact Or.inr (Or.inl ⟨q, rfl, copy_shared B p e q⟩)
  · exact Or.inr (Or.inr ⟨hy, PortAdjunction.copy_nonport e ⟨y, hy⟩⟩)

theorem eq_of_copy_eq {d e : B} {y z : Y} (h : copy B p d y = copy B p e z) :
    y = z ∧ (y ∉ P → d = e) ∧ (y = p.val → d = e) := by
  have hyz : y = z := by simpa using congrArg (project B p) h
  subst hyz
  refine ⟨rfl, fun hy ↦ ?_, fun hy ↦ ?_⟩
  · have h₁ : copy B p d y = PortAdjunction.bulk d ⟨y, hy⟩ := PortAdjunction.copy_nonport d ⟨y, hy⟩
    have h₂ : copy B p e y = PortAdjunction.bulk e ⟨y, hy⟩ := PortAdjunction.copy_nonport e ⟨y, hy⟩
    rw [h₁, h₂] at h
    exact (PortAdjunction.bulk.inj h).1
  · subst hy
    rw [copy_base, copy_base] at h
    simpa [base] using h

/-- The preimage in a copy of a union of pieces of copies meeting the ports only at the attaching
port. -/
theorem preimage_copy_biUnion (C : Set B) (K : B → Set Y) (hK : ∀ e, K e ∩ P ⊆ {p.val})
    (d : B) : copy B p d ⁻¹' (⋃ e ∈ C, copy B p e '' K e) = {y | d ∈ C ∧ y ∈ K d} := by
  ext y
  simp only [mem_preimage, mem_iUnion, mem_image, mem_ofPred_eq, exists_prop]
  constructor
  · rintro ⟨e, he, z, hz, h⟩
    obtain ⟨rfl, h₁, h₂⟩ := eq_of_copy_eq B p h
    by_cases hzP : z ∈ P
    · obtain rfl := h₂ (hK e ⟨hz, hzP⟩)
      exact ⟨he, hz⟩
    · obtain rfl := h₁ hzP
      exact ⟨he, hz⟩
  · rintro ⟨hd, hy⟩
    exact ⟨d, hd, y, hy, rfl⟩

theorem preimage_spine_biUnion (C : Set B) (K : B → Set Y) (hK : ∀ e, K e ∩ P ⊆ {p.val}) :
    PortAdjunction.spine ⁻¹' (⋃ e ∈ C, copy B p e '' K e) =
      Sum.inl '' {e | e ∈ C ∧ p.val ∈ K e} := by
  ext z
  simp only [mem_preimage, mem_iUnion, mem_image, mem_ofPred_eq, exists_prop]
  constructor
  · rintro ⟨e, he, y, hy, h⟩
    rcases copy_cases B p e y with ⟨rfl, hc⟩ | ⟨q, rfl, hc⟩ | ⟨hyP, hc⟩
    · rw [hc] at h
      exact ⟨e, ⟨he, hy⟩, by simpa [base] using h⟩
    · exact absurd (hK e ⟨hy, q.point.property⟩) fun h' ↦ q.ne (Subtype.ext h')
    · rw [hc] at h
      cases h
  · rintro ⟨e, ⟨he, hp⟩, rfl⟩
    exact ⟨e, he, p.val, hp, copy_base B p e⟩

/-- The preimage in a copy of a tube of pieces of copies through a shared port. -/
theorem preimage_copy_iUnion (q : Other p) (K : B → Set Y)
    (hK : ∀ e, K e ∩ P ⊆ {q.point.val}) (hq : ∀ e, q.point.val ∈ K e) (d : B) :
    copy B p d ⁻¹' (⋃ e, copy B p e '' K e) = K d := by
  ext y
  simp only [mem_preimage, mem_iUnion, mem_image]
  constructor
  · rintro ⟨e, z, hz, h⟩
    obtain ⟨rfl, h₁, -⟩ := eq_of_copy_eq B p h
    by_cases hzP : z ∈ P
    · rw [show z = q.point.val from hK e ⟨hz, hzP⟩]
      exact hq d
    · obtain rfl := h₁ hzP
      exact hz
  · exact fun hy ↦ ⟨d, y, hy, rfl⟩

theorem preimage_spine_iUnion [Nonempty B] (q : Other p) (K : B → Set Y)
    (hK : ∀ e, K e ∩ P ⊆ {q.point.val}) (hq : ∀ e, q.point.val ∈ K e) :
    PortAdjunction.spine ⁻¹' (⋃ e, copy B p e '' K e) = {Sum.inr q} := by
  ext z
  simp only [mem_preimage, mem_iUnion, mem_image, mem_singleton_iff]
  constructor
  · rintro ⟨e, y, hy, h⟩
    rcases copy_cases B p e y with ⟨rfl, hc⟩ | ⟨r, rfl, hc⟩ | ⟨hyP, hc⟩
    · exact absurd (hK e ⟨hy, p.property⟩) fun h' ↦ q.ne (Subtype.ext h'.symm)
    · obtain rfl := Other.ext_val p (hK e ⟨hy, r.point.property⟩)
      rw [hc] at h
      simpa [shared] using h.symm
    · rw [hc] at h
      cases h
  · rintro rfl
    exact ⟨Classical.arbitrary B, q.point.val, hq _, copy_shared B p _ q⟩

/-- A function on the bouquet given by its values on the fibre, on the shared ports and on the
copies. -/
def labelFun {T : Type*} (g : B → T) (c : Other p → T) (φ : B → Y → T) : Space B p → T
  | .spine (.inl e) => g e
  | .spine (.inr q) => c q
  | .bulk e s => φ e s.val

theorem copy_nonport' (e : B) (s : (Pᶜ : Set Y)) :
    copy B p e s.val = PortAdjunction.bulk e s :=
  PortAdjunction.copy_nonport e s

theorem labelFun_copy {T : Type*} (g : B → T) (c : Other p → T) (φ : B → Y → T)
    (hp : ∀ e, φ e p.val = g e) (hq : ∀ e q, φ e q.point.val = c q) (e : B) (y : Y) :
    labelFun B p g c φ (copy B p e y) = φ e y := by
  rcases copy_cases B p e y with ⟨rfl, h⟩ | ⟨q, rfl, h⟩ | ⟨hy, h⟩
  · rw [h]
    exact (hp e).symm
  · rw [h]
    exact (hq e q).symm
  · rw [h]
    rfl

end Carrier

section Topology

variable {Y : Type*} {P : Set Y} (B : Type*) (p : P)
variable [TopologicalSpace Y] [TopologicalSpace B]

theorem continuous_labelFun {T : Type*} [TopologicalSpace T] {g : B → T} {c : Other p → T}
    {φ : B → Y → T} (hg : Continuous g) (hφ : ∀ e, Continuous (φ e))
    (hp : ∀ e, φ e p.val = g e) (hq : ∀ e q, φ e q.point.val = c q) :
    Continuous (labelFun B p g c φ) := by
  refine PortAdjunction.continuous_iff.mpr
    ⟨continuous_sum_dom.mpr ⟨hg, continuous_of_discreteTopology⟩, fun e ↦ ?_⟩
  rw [show labelFun B p g c φ ∘ PortAdjunction.copy e = φ e from
    funext (labelFun_copy B p g c φ hp hq e)]
  exact hφ e

/-- Attaching copies of a Hausdorff model along a set of ports all of whose subsets are closed
to a Hausdorff fibre gives a Hausdorff space. -/
theorem t2Space [T2Space B] [T2Space Y] (hP : ∀ s ⊆ P, IsClosed s) : T2Space (Space B p) := by
  refine ⟨fun x y hxy ↦ ?_⟩
  by_cases hpr : project B p x = project B p y
  swap
  · obtain ⟨U, V, hU, hV, hxU, hyV, hUV⟩ := t2_separation hpr
    exact ⟨_, _, hU.preimage (continuous_project B p), hV.preimage (continuous_project B p),
      hxU, hyV, hUV.preimage _⟩
  cases x with
  | spine z =>
    cases y with
    | spine z' =>
      cases z with
      | inl b =>
        cases z' with
        | inl d =>
          have hbd : b ≠ d := fun h ↦ hxy (h ▸ rfl)
          obtain ⟨V₁, V₂, hV₁, hV₂, hb, hd, hV⟩ := t2_separation hbd
          let G : Set Y := (P \ {p.val})ᶜ
          have hGo : IsOpen G := (hP _ sdiff_subset).isOpen_compl
          have hpG : p.val ∈ G := fun h ↦ h.2 rfl
          have hG : ∀ _ : B, G ∩ P ⊆ {p.val} := fun _ y hy ↦ by_contra fun h ↦ hy.1 ⟨hy.2, h⟩
          have hopen (V : Set B) (hVo : IsOpen V) :
              IsOpen (⋃ e ∈ V, copy B p e '' (fun _ ↦ G) e) := by
            refine PortAdjunction.isOpen_iff.mpr ⟨?_, fun e ↦ ?_⟩
            · rw [preimage_spine_biUnion B p V (fun _ ↦ G) hG]
              exact isOpenMap_inl _ (by simpa [hpG] using hVo)
            · rw [preimage_copy_biUnion B p V (fun _ ↦ G) hG]
              exact isOpen_setOf_and hGo
          refine ⟨_, _, hopen V₁ hV₁, hopen V₂ hV₂, mem_biUnion hb ⟨p.val, hpG, copy_base B p b⟩,
            mem_biUnion hd ⟨p.val, hpG, copy_base B p d⟩, Set.disjoint_left.mpr ?_⟩
          intro w hw₁ hw₂
          obtain ⟨e, he, y, hy, rfl⟩ := mem_iUnion₂.mp hw₁
          have h₂ : y ∈ copy B p e ⁻¹' ⋃ e ∈ V₂, copy B p e '' (fun _ ↦ G) e := hw₂
          rw [preimage_copy_biUnion B p V₂ (fun _ ↦ G) hG] at h₂
          exact Set.disjoint_left.mp hV he h₂.1
        | inr r =>
          simp only [project] at hpr
          exact (r.ne (Subtype.ext hpr.symm)).elim
      | inr q =>
        cases z' with
        | inl d =>
          simp only [project] at hpr
          exact (q.ne (Subtype.ext hpr)).elim
        | inr r =>
          simp only [project] at hpr
          exact (hxy (by rw [Other.ext_val p hpr])).elim
    | bulk d s =>
      exfalso
      cases z with
      | inl b =>
        simp only [project] at hpr
        exact s.property (hpr ▸ p.property)
      | inr q =>
        simp only [project] at hpr
        exact s.property (hpr ▸ q.point.property)
  | bulk b t =>
    cases y with
    | spine z =>
      exfalso
      cases z with
      | inl d =>
        simp only [project] at hpr
        exact t.property (hpr ▸ p.property)
      | inr q =>
        simp only [project] at hpr
        exact t.property (hpr ▸ q.point.property)
    | bulk d s =>
      have hts : t = s := Subtype.ext hpr
      subst hts
      have hbd : b ≠ d := fun h ↦ hxy (h ▸ rfl)
      refine ⟨range (PortAdjunction.bulk (attach := attach B p) b),
        range (PortAdjunction.bulk (attach := attach B p) d),
        PortAdjunction.isOpen_range_bulk (hP P Subset.rfl) b,
        PortAdjunction.isOpen_range_bulk (hP P Subset.rfl) d, mem_range_self t, mem_range_self t,
        Set.disjoint_left.mpr ?_⟩
      rintro _ ⟨u, rfl⟩ ⟨v, hv⟩
      exact hbd (PortAdjunction.bulk.inj hv).1.symm

/-- Attaching copies of a regular model along a set of ports all of whose subsets are closed to
a regular fibre gives a regular space. -/
theorem regularSpace [Nonempty B] [RegularSpace B] [RegularSpace Y]
    (hP : ∀ s ⊆ P, IsClosed s) : RegularSpace (Space B p) := by
  refine .of_exists_mem_nhds_isClosed_subset fun x s hs ↦ ?_
  obtain ⟨U, hUs, hUo, hxU⟩ := mem_nhds_iff.mp hs
  have hUo' := PortAdjunction.isOpen_iff.mp hUo
  cases x with
  | spine z =>
    cases z with
    | inl b =>
      let V₀ : Set B := Sum.inl ⁻¹' (PortAdjunction.spine ⁻¹' U)
      have hV₀ : IsOpen V₀ := hUo'.1.preimage continuous_inl
      have hbV₀ : b ∈ V₀ := hxU
      obtain ⟨C, hC, hCc, hCV⟩ := exists_mem_nhds_isClosed_subset (hV₀.mem_nhds hbV₀)
      have hex : ∀ e : B, ∃ K : Set Y, IsClosed K ∧ K ⊆ copy B p e ⁻¹' U ∩ (P \ {p.val})ᶜ ∧
          (e ∈ V₀ → K ∈ 𝓝 p.val) := by
        intro e
        by_cases he : e ∈ V₀
        · have hO : IsOpen (copy B p e ⁻¹' U ∩ (P \ {p.val})ᶜ) :=
            (hUo'.2 e).inter (hP _ sdiff_subset).isOpen_compl
          have hpO : p.val ∈ copy B p e ⁻¹' U ∩ (P \ {p.val})ᶜ :=
            ⟨by rw [mem_preimage, copy_base]; exact he, fun h ↦ h.2 rfl⟩
          obtain ⟨K, hK, hKc, hKO⟩ := exists_mem_nhds_isClosed_subset (hO.mem_nhds hpO)
          exact ⟨K, hKc, hKO, fun _ ↦ hK⟩
        · exact ⟨∅, isClosed_empty, empty_subset _, fun h ↦ (he h).elim⟩
      choose K hKc hKO hKn using hex
      have hKP : ∀ e, K e ∩ P ⊆ {p.val} := fun e y hy ↦
        by_contra fun h ↦ (hKO e hy.1).2 ⟨hy.2, h⟩
      have hKP' : ∀ e, interior (K e) ∩ P ⊆ {p.val} := fun e y hy ↦
        hKP e ⟨interior_subset hy.1, hy.2⟩
      refine ⟨⋃ e ∈ C, copy B p e '' K e, ?_, ?_, ?_⟩
      · refine mem_of_superset (IsOpen.mem_nhds
          (s := ⋃ e ∈ interior C, copy B p e '' interior (K e)) ?_ ?_) ?_
        · refine PortAdjunction.isOpen_iff.mpr ⟨?_, fun e ↦ ?_⟩
          · rw [preimage_spine_biUnion B p _ _ hKP']
            have : {e | e ∈ interior C ∧ p.val ∈ interior (K e)} = interior C :=
              Subset.antisymm (fun e he ↦ he.1) fun e he ↦
                ⟨he, mem_interior_iff_mem_nhds.mpr (hKn e (hCV (interior_subset he)))⟩
            rw [this]
            exact isOpenMap_inl _ isOpen_interior
          · rw [preimage_copy_biUnion B p _ _ hKP']
            exact isOpen_setOf_and isOpen_interior
        · exact mem_biUnion (mem_interior_iff_mem_nhds.mpr hC)
            ⟨p.val, mem_interior_iff_mem_nhds.mpr (hKn b hbV₀), copy_base B p b⟩
        · exact biUnion_mono interior_subset fun e _ ↦ image_mono interior_subset
      · refine PortAdjunction.isClosed_iff.mpr ⟨?_, fun e ↦ ?_⟩
        · rw [preimage_spine_biUnion B p _ _ hKP]
          have : {e | e ∈ C ∧ p.val ∈ K e} = C :=
            Subset.antisymm (fun e he ↦ he.1) fun e he ↦ ⟨he, mem_of_mem_nhds (hKn e (hCV he))⟩
          rw [this]
          exact isClosedMap_inl _ hCc
        · rw [preimage_copy_biUnion B p _ _ hKP]
          exact isClosed_setOf_and (hKc e)
      · intro w hw
        obtain ⟨e, -, y, hy, rfl⟩ := mem_iUnion₂.mp hw
        exact hUs (hKO e hy).1
    | inr q =>
      have hex : ∀ e : B, ∃ K : Set Y, K ∈ 𝓝 q.point.val ∧ IsClosed K ∧
          K ⊆ copy B p e ⁻¹' U ∩ (P \ {q.point.val})ᶜ := by
        intro e
        have hO : IsOpen (copy B p e ⁻¹' U ∩ (P \ {q.point.val})ᶜ) :=
          (hUo'.2 e).inter (hP _ sdiff_subset).isOpen_compl
        exact exists_mem_nhds_isClosed_subset (hO.mem_nhds
          ⟨by rw [mem_preimage, copy_shared]; exact hxU, fun h ↦ h.2 rfl⟩)
      choose K hK hKc hKO using hex
      have hKP : ∀ e, K e ∩ P ⊆ {q.point.val} := fun e y hy ↦
        by_contra fun h ↦ (hKO e hy.1).2 ⟨hy.2, h⟩
      have hKP' : ∀ e, interior (K e) ∩ P ⊆ {q.point.val} := fun e y hy ↦
        hKP e ⟨interior_subset hy.1, hy.2⟩
      have hq : ∀ e, q.point.val ∈ K e := fun e ↦ mem_of_mem_nhds (hK e)
      have hq' : ∀ e, q.point.val ∈ interior (K e) := fun e ↦ mem_interior_iff_mem_nhds.mpr (hK e)
      refine ⟨⋃ e, copy B p e '' K e, ?_, ?_, ?_⟩
      · refine mem_of_superset (IsOpen.mem_nhds
          (s := ⋃ e, copy B p e '' interior (K e)) ?_ ?_)
          (iUnion_mono fun e ↦ image_mono interior_subset)
        · refine PortAdjunction.isOpen_iff.mpr ⟨?_, fun e ↦ ?_⟩
          · rw [preimage_spine_iUnion B p q _ hKP' hq', ← image_singleton]
            exact isOpenMap_inr _ (isOpen_discrete _)
          · rw [preimage_copy_iUnion B p q _ hKP' hq']
            exact isOpen_interior
        · exact mem_iUnion.mpr ⟨Classical.arbitrary B, q.point.val, hq' _, copy_shared B p _ q⟩
      · refine PortAdjunction.isClosed_iff.mpr ⟨?_, fun e ↦ ?_⟩
        · rw [preimage_spine_iUnion B p q _ hKP hq, ← image_singleton]
          exact isClosedMap_inr _ (isClosed_discrete _)
        · rw [preimage_copy_iUnion B p q _ hKP hq]
          exact hKc e
      · intro w hw
        obtain ⟨e, y, hy, rfl⟩ := mem_iUnion.mp hw
        exact hUs (hKO e hy).1
  | bulk b t =>
    have hc : copy B p b t.val = PortAdjunction.bulk b t := PortAdjunction.copy_nonport b t
    have hO : IsOpen (copy B p b ⁻¹' U ∩ Pᶜ) := (hUo'.2 b).inter (hP P Subset.rfl).isOpen_compl
    obtain ⟨K, hK, hKc, hKO⟩ := exists_mem_nhds_isClosed_subset
      (hO.mem_nhds ⟨by rw [mem_preimage, hc]; exact hxU, t.property⟩)
    have hKP : ∀ e : B, (fun _ : B ↦ K) e ∩ P ⊆ {p.val} := fun _ y hy ↦ ((hKO hy.1).2 hy.2).elim
    refine ⟨⋃ e ∈ ({b} : Set B), copy B p e '' (fun _ ↦ K) e, ?_, ?_, ?_⟩
    · refine mem_of_superset ((PortAdjunction.open_copy b isOpen_interior fun y hy ↦
        (hKO (interior_subset hy)).2).mem_nhds ⟨t.val, mem_interior_iff_mem_nhds.mpr hK, hc⟩) ?_
      exact (image_mono interior_subset).trans
        (subset_biUnion_of_mem (u := fun e ↦ copy B p e '' K) (mem_singleton b))
    · refine PortAdjunction.isClosed_iff.mpr ⟨?_, fun e ↦ ?_⟩
      · rw [preimage_spine_biUnion B p _ _ hKP]
        have : {e | e ∈ ({b} : Set B) ∧ p.val ∈ (fun _ : B ↦ K) e} = ∅ :=
          eq_empty_of_forall_notMem fun e he ↦ (hKO he.2).2 p.property
        rw [this, image_empty]
        exact isClosed_empty
      · rw [preimage_copy_biUnion B p _ _ hKP]
        exact isClosed_setOf_and hKc
    · intro w hw
      obtain ⟨e, he, y, hy, rfl⟩ := mem_iUnion₂.mp hw
      rw [mem_singleton_iff.mp he]
      exact hUs (hKO hy).1

/-- Attaching copies of a completely regular model along a set of ports all of whose subsets are
closed to a completely regular fibre gives a completely regular space. -/
theorem completelyRegularSpace [CompletelyRegularSpace B] [CompletelyRegularSpace Y]
    (hP : ∀ s ⊆ P, IsClosed s) : CompletelyRegularSpace (Space B p) := by
  classical
  refine ⟨fun x F hF hxF ↦ ?_⟩
  have hF' := PortAdjunction.isClosed_iff.mp hF
  cases x with
  | spine z =>
    cases z with
    | inl b =>
      let V₀ : Set B := Sum.inl ⁻¹' (PortAdjunction.spine ⁻¹' F)
      obtain ⟨g, hg, hgb, hg1⟩ :=
        CompletelyRegularSpace.completely_regular b V₀ (hF'.1.preimage continuous_inl) hxF
      have hex : ∀ e : B, ∃ ψ : Y → I, Continuous ψ ∧
          EqOn ψ 1 (copy B p e ⁻¹' F ∪ P \ {p.val}) ∧ (e ∉ V₀ → ψ p.val = 0) := by
        intro e
        by_cases he : e ∈ V₀
        · exact ⟨1, continuous_const, fun _ _ ↦ rfl, fun h ↦ (h he).elim⟩
        · obtain ⟨ψ, hψ, hψp, hψ1⟩ := CompletelyRegularSpace.completely_regular p.val
            (copy B p e ⁻¹' F ∪ P \ {p.val}) ((hF'.2 e).union (hP _ sdiff_subset)) (by
              rintro (h | h)
              · exact he (by rwa [mem_preimage, copy_base] at h)
              · exact h.2 rfl)
          exact ⟨ψ, hψ, hψ1, fun _ ↦ hψp⟩
      choose ψ hψ hψ1 hψp using hex
      have hp : ∀ e, max (g e) (ψ e p.val) = g e := fun e ↦ by
        by_cases he : e ∈ V₀
        · rw [hg1 he]
          exact max_eq_left le_one'
        · rw [hψp e he]
          exact max_eq_left nonneg'
      have hq : ∀ e (q : Other p), max (g e) (ψ e q.point.val) = 1 := fun e q ↦ by
        rw [hψ1 e (Or.inr ⟨q.point.property, fun h ↦ q.ne (Subtype.ext h)⟩)]
        exact max_eq_right le_one'
      refine ⟨labelFun B p g (fun _ ↦ 1) (fun e y ↦ max (g e) (ψ e y)),
        continuous_labelFun B p hg (fun e ↦ continuous_const.max (hψ e)) hp hq, hgb, ?_⟩
      intro w hw
      cases w with
      | spine z =>
        cases z with
        | inl e => exact hg1 hw
        | inr r => rfl
      | bulk e s =>
        change max (g e) (ψ e s.val) = 1
        rw [hψ1 e (Or.inl (by rwa [mem_preimage, copy_nonport']))]
        exact max_eq_right le_one'
    | inr q =>
      have hex : ∀ e : B, ∃ ψ : Y → I, Continuous ψ ∧ ψ q.point.val = 0 ∧
          EqOn ψ 1 (copy B p e ⁻¹' F ∪ P \ {q.point.val}) := fun e ↦
        CompletelyRegularSpace.completely_regular _ _ ((hF'.2 e).union (hP _ sdiff_subset)) (by
          rintro (h | h)
          · exact hxF (by rwa [mem_preimage, copy_shared] at h)
          · exact h.2 rfl)
      choose ψ hψ hψq hψ1 using hex
      refine ⟨labelFun B p (fun _ ↦ 1) (fun r ↦ if r = q then 0 else 1) ψ,
        continuous_labelFun B p continuous_const hψ
          (fun e ↦ hψ1 e (Or.inr ⟨p.property, fun h ↦ q.ne (Subtype.ext h.symm)⟩))
          (fun e r ↦ ?_), by simp [labelFun], ?_⟩
      · split_ifs with hr
        · subst hr
          exact hψq e
        · exact hψ1 e (Or.inr ⟨r.point.property, fun h ↦ hr (Other.ext_val p h)⟩)
      · intro w hw
        cases w with
        | spine z =>
          cases z with
          | inl e => rfl
          | inr r =>
            have hr : r ≠ q := by
              rintro rfl
              exact hxF hw
            change (if r = q then 0 else 1) = 1
            simp [hr]
        | bulk e s =>
          exact hψ1 e (Or.inl (by rwa [mem_preimage, copy_nonport']))
  | bulk b t =>
    have hc : copy B p b t.val = PortAdjunction.bulk b t := PortAdjunction.copy_nonport b t
    obtain ⟨φ, hφ, hφt, hφ1⟩ := CompletelyRegularSpace.completely_regular t.val
      (copy B p b ⁻¹' F ∪ P) ((hF'.2 b).union (hP P Subset.rfl)) (by
        rintro (h | h)
        · exact hxF (by rwa [mem_preimage, hc] at h)
        · exact t.property h)
    have h1 : ∀ e (y : Y), y ∈ P → (if e = b then φ y else 1) = 1 := fun e y hy ↦ by
      split_ifs
      · exact hφ1 (Or.inr hy)
      · rfl
    refine ⟨labelFun B p (fun _ ↦ 1) (fun _ ↦ 1) (fun e y ↦ if e = b then φ y else 1),
      continuous_labelFun B p continuous_const (fun e ↦ by
        split_ifs
        · exact hφ
        · exact continuous_const) (fun e ↦ h1 e _ p.property)
        (fun e q ↦ h1 e _ q.point.property), by simp [labelFun, hφt], ?_⟩
    intro w hw
    cases w with
    | spine z =>
      cases z with
      | inl e => rfl
      | inr r => rfl
    | bulk e s =>
      change (if e = b then φ s.val else 1) = 1
      split_ifs with he
      · subst he
        exact hφ1 (Or.inl (by rwa [mem_preimage, copy_nonport']))
      · rfl

end Topology

section Countability

variable {Y : Type} {P : Set Y} (B : Type*) (p : P)
variable [TopologicalSpace Y] [TopologicalSpace B]

/-- With infinitely many copies, a shared port each of whose neighbourhoods in the model leaves
the ports has no countable neighbourhood base: choosing a point off the ports in the `n`-th copy
inside the `n`-th basic neighbourhood gives a closed set avoiding the port that meets every basic
neighbourhood. -/
theorem not_isCountablyGenerated_nhds_shared [Infinite B] [T1Space Y] (q : Other p)
    (meet : ∀ V : Set Y, IsOpen V → q.point.val ∈ V → ∃ y ∈ V, y ∉ P) :
    ¬(𝓝 (shared B p q)).IsCountablyGenerated := by
  intro _
  obtain ⟨V, hV⟩ := Filter.exists_antitone_basis (𝓝 (shared B p q))
  let d := Infinite.natEmbedding B
  have step (n : ℕ) : ∃ y ∈ copy B p (d n) ⁻¹' interior (V n), y ∉ P :=
    meet _ (isOpen_interior.preimage (PortAdjunction.continuous_copy (d n)))
      (by rw [mem_preimage, copy_shared]; exact mem_interior_iff_mem_nhds.mpr (hV.mem n))
  choose y hy hp using step
  let f (n : ℕ) := copy B p (d n) (y n)
  have hf (n : ℕ) : f n = PortAdjunction.bulk (d n) ⟨y n, hp n⟩ :=
    copy_nonport' B p (d n) ⟨y n, hp n⟩
  have hc : IsClosed (range f) := by
    refine PortAdjunction.isClosed_iff.mpr ⟨?_, fun b ↦ ?_⟩
    · convert isClosed_empty
      refine eq_empty_of_forall_notMem fun z ⟨n, hn⟩ ↦ ?_
      rw [hf n] at hn
      cases hn
    · apply Set.Subsingleton.isClosed
      rintro u ⟨i, hi⟩ v ⟨j, hj⟩
      obtain ⟨rfl, hbi, -⟩ := eq_of_copy_eq B p (d := d i) (e := b) hi
      obtain ⟨rfl, hbj, -⟩ := eq_of_copy_eq B p (d := d j) (e := b) hj
      rw [d.injective ((hbi (hp i)).trans (hbj (hp j)).symm)]
  have hn : shared B p q ∉ range f := by
    rintro ⟨n, he⟩
    rw [← copy_shared B p (d n) q] at he
    exact hp n ((injective_copy B p (d n) he).symm ▸ q.point.property)
  obtain ⟨n, hs⟩ := hV.mem_iff.mp (hc.isOpen_compl.mem_nhds hn)
  exact hs (interior_subset (hy n)) (mem_range_self n)

/-- A copy of the complement of the ports is an open subspace of the bouquet. -/
theorem isOpenEmbedding_copy_compl (hP : IsClosed P) (b : B) :
    IsOpenEmbedding fun z : (Pᶜ : Set Y) ↦ copy B p b z.val := by
  refine .of_isEmbedding_isOpenMap ((embedding B p b).comp IsEmbedding.subtypeVal) fun t ht ↦ ?_
  rw [show (fun z : (Pᶜ : Set Y) ↦ copy B p b z.val) '' t = copy B p b '' (Subtype.val '' t) by
    rw [← image_comp]; rfl]
  exact PortAdjunction.open_copy b (hP.isOpen_compl.isOpenMap_subtypeVal t ht) (by
    rintro _ ⟨z, -, rfl⟩
    exact z.property)

/-- Over an infinite fibre and a first countable model, a point off the ports of a copy has a
countable neighbourhood base while a shared port as in
`PortBouquet.not_isCountablyGenerated_nhds_shared` has none, so the bouquet is not homogeneous. -/
theorem not_homogeneousSpace [Infinite B] [T1Space Y] [FirstCountableTopology Y]
    (hP : IsClosed P) (q : Other p)
    (meet : ∀ V : Set Y, IsOpen V → q.point.val ∈ V → ∃ y ∈ V, y ∉ P) {y₀ : Y} (hy₀ : y₀ ∉ P) :
    ¬HomogeneousSpace (Space B p) := by
  intro hh
  let b := Classical.arbitrary B
  obtain ⟨h, hh'⟩ := hh.out (copy B p b y₀) (shared B p q)
  apply not_isCountablyGenerated_nhds_shared B p q meet
  have : (𝓝 (copy B p b y₀)).IsCountablyGenerated := by
    rw [show copy B p b y₀ = (fun z : (Pᶜ : Set Y) ↦ copy B p b z.val) ⟨y₀, hy₀⟩ from rfl,
      ← (isOpenEmbedding_copy_compl B p hP b).map_nhds_eq]
    infer_instance
  rw [← hh', ← h.map_nhds_eq]
  infer_instance

end Countability

end PortBouquet

namespace SharpBouquet

section Separation

open PortBouquet (Other)

variable {Y : Type} {P : Set Y} (B : Type*) (p₀ : P) (p₁ : Other p₀) (loose : Bool)

/-- A function on the product-collar bouquet given by its values on the fibre, on the shared
ports and on the copies. -/
def labelFun {T : Type*} (g : B → T) (c : Other p₀ → T) (φ : B → Y → T) :
    Space B p₀ p₁ loose → T :=
  fun x ↦ PortBouquet.labelFun B p₀ g c φ x.val

theorem labelFun_copy {T : Type*} {g : B → T} {c : Other p₀ → T} {φ : B → Y → T}
    (hp : ∀ e, φ e p₀.val = g e) (hq : ∀ e q, φ e q.point.val = c q) (e : B) (y : Y) :
    labelFun B p₀ p₁ loose g c φ (copy B p₀ p₁ loose e y) = φ e y :=
  PortBouquet.labelFun_copy B p₀ g c φ hp hq e y

variable [TopologicalSpace Y] [TopologicalSpace B]

/-- A function on the product-collar bouquet is continuous if it is continuous on each copy,
jointly continuous in the fibre and the model at the attaching port, and constant along a
uniform tube around each shared port. -/
theorem continuous_labelFun {T : Type*} [TopologicalSpace T] {g : B → T} {c : Other p₀ → T}
    {φ : B → Y → T} (hp : ∀ e, φ e p₀.val = g e) (hq : ∀ e q, φ e q.point.val = c q)
    (hφ : ∀ e, Continuous (φ e))
    (hbase : ∀ d, ContinuousAt (fun z : B × Y ↦ φ z.1 z.2) (d, p₀.val))
    (hshared : ∀ q : Other p₀, ∃ U, IsOpen U ∧ q.point.val ∈ U ∧ ∀ e, ∀ y ∈ U, φ e y = c q)
    (hP : ∀ s ⊆ P, IsClosed s) : Continuous (labelFun B p₀ p₁ false g c φ) := by
  have hcopy := labelFun_copy B p₀ p₁ false hp hq
  refine continuous_iff_continuousAt.mpr fun x ↦ ?_
  rcases cases_point B p₀ p₁ false x with ⟨d, rfl⟩ | ⟨q, rfl⟩ | ⟨b, y, hyP, rfl⟩
  · intro N hN
    rw [← copy_base, hcopy] at hN
    obtain ⟨V, hV, U, hU, hVU⟩ := mem_nhds_prod_iff.mp (hbase d hN)
    let G := interior U ∩ (P \ {p₀.val})ᶜ
    have hGo : IsOpen G := isOpen_interior.inter (hP _ sdiff_subset).isOpen_compl
    have hGP : G ∩ P ⊆ {p₀.val} := fun z hz ↦ by_contra fun h ↦ hz.1.2 ⟨hz.2, h⟩
    refine Filter.mem_map.mpr (mem_of_superset ((isOpen_collar B p₀ p₁ false hGo isOpen_interior
      hGP).mem_nhds ⟨d, mem_interior_iff_mem_nhds.mpr hV, p₀.val,
        ⟨mem_interior_iff_mem_nhds.mpr hU, fun h ↦ h.2 rfl⟩, (copy_base _ _ _ _ _).symm⟩) ?_)
    rintro _ ⟨e, he, z, hz, rfl⟩
    rw [mem_preimage, hcopy]
    exact hVU (show (e, z) ∈ V ×ˢ U from ⟨interior_subset he, interior_subset hz.1⟩)
  · obtain ⟨U, hU, hqU, hc⟩ := hshared q
    let G := U ∩ (P \ {q.point.val})ᶜ
    have hGo : IsOpen G := hU.inter (hP _ sdiff_subset).isOpen_compl
    have hGP : G ∩ P ⊆ {q.point.val} := fun z hz ↦ by_contra fun h ↦ hz.1.2 ⟨hz.2, h⟩
    have : labelFun B p₀ p₁ false g c φ =ᶠ[𝓝 (shared B p₀ p₁ false q)] fun _ ↦ c q := by
      filter_upwards [(isOpen_tube B p₀ p₁ false q hGo ⟨hqU, fun h ↦ h.2 rfl⟩ hGP).mem_nhds
        (mem_insert _ _)] with w hw
      rcases hw with rfl | ⟨e, z, hz, rfl⟩
      · rfl
      · rw [hcopy]
        exact hc e z hz.1
    exact continuousAt_const.congr this.symm
  · have : labelFun B p₀ p₁ false g c φ =ᶠ[𝓝 (copy B p₀ p₁ false b y)]
        (φ b ∘ project B p₀ p₁ false) := by
      filter_upwards [(open_copy B p₀ p₁ false b (hP P Subset.rfl).isOpen_compl
        fun _ h ↦ h).mem_nhds ⟨y, hyP, rfl⟩] with w hw
      obtain ⟨z, -, rfl⟩ := hw
      rw [hcopy, comp_apply, project_copy]
    exact ((hφ b).continuousAt.comp (continuous_project B p₀ p₁ false).continuousAt).congr
      this.symm

/-- A set inside the preimage of a closed set of the model is closed if its traces on the copies
are closed and the closed set avoids the attaching port and the shared ports outside it. -/
theorem isClosed_of_subset_preimage_project {K : Set Y} (hK : IsClosed K)
    {t : Set (Space B p₀ p₁ false)} (ht : t ⊆ project B p₀ p₁ false ⁻¹' K) (hp : p₀.val ∉ K)
    (hq : ∀ r : Other p₀, shared B p₀ p₁ false r ∉ t → r.point.val ∉ K)
    (hc : ∀ d, IsClosed (copy B p₀ p₁ false d ⁻¹' t)) : IsClosed t := by
  rw [← isOpen_compl_iff]
  refine ⟨fun d ↦ (hc d).isOpen_compl, fun d _ ↦ ⟨Kᶜ, univ, hK.isOpen_compl, isOpen_univ, hp,
    trivial, fun e _ y hy hmem ↦ hy ?_⟩, fun r hr ↦ Or.inr ⟨Kᶜ, hK.isOpen_compl, hq r hr,
    fun e y hy hmem ↦ hy ?_⟩⟩
  · simpa using ht hmem
  · simpa using ht hmem

/-- The product-collar bouquet of copies of a regular model along a set of ports all of whose
subsets are closed over a regular fibre is regular. -/
theorem regularSpace [RegularSpace B] [RegularSpace Y] (hP : ∀ s ⊆ P, IsClosed s) :
    RegularSpace (Space B p₀ p₁ false) := by
  refine .of_exists_mem_nhds_isClosed_subset fun x s hs ↦ ?_
  obtain ⟨O, hOs, hOo, hxO⟩ := mem_nhds_iff.mp hs
  rcases cases_point B p₀ p₁ false x with ⟨b, rfl⟩ | ⟨q, rfl⟩ | ⟨b, y, hyP, rfl⟩
  · obtain ⟨U₀, V₀, hU₀, hV₀, hp₀, hb₀, hsub⟩ := hOo.2.1 b hxO
    obtain ⟨C, hC, hCc, hCV⟩ := exists_mem_nhds_isClosed_subset (hV₀.mem_nhds hb₀)
    have hO' : IsOpen (U₀ ∩ (P \ {p₀.val})ᶜ) := hU₀.inter (hP _ sdiff_subset).isOpen_compl
    obtain ⟨K, hK, hKc, hKO⟩ :=
      exists_mem_nhds_isClosed_subset (hO'.mem_nhds ⟨hp₀, fun h ↦ h.2 rfl⟩)
    have hKP : K ∩ P ⊆ {p₀.val} := fun z hz ↦ by_contra fun h ↦ (hKO hz.1).2 ⟨hz.2, h⟩
    have hint : interior K ∩ P ⊆ {p₀.val} := fun z hz ↦ hKP ⟨interior_subset hz.1, hz.2⟩
    have hcl : closure (interior K) ∩ P ⊆ {p₀.val} := fun z hz ↦
      hKP ⟨closure_minimal interior_subset hKc hz.1, hz.2⟩
    refine ⟨closure (collar B p₀ p₁ false (interior K) (interior C)),
      mem_of_superset ((isOpen_collar B p₀ p₁ false isOpen_interior isOpen_interior hint).mem_nhds
        ⟨b, mem_interior_iff_mem_nhds.mpr hC, p₀.val, mem_interior_iff_mem_nhds.mpr hK,
          (copy_base B p₀ p₁ false b).symm⟩) subset_closure, isClosed_closure, ?_⟩
    refine (closure_collar_subset B p₀ p₁ false hcl hP).trans ?_
    rintro _ ⟨d, hd, z, hz, rfl⟩
    exact hOs (hsub d (hCV (closure_minimal interior_subset hCc hd)) z
      (hKO (closure_minimal interior_subset hKc hz)).1)
  · rcases hOo.2.2 q hxO with ⟨h, -⟩ | ⟨U₀, hU₀, hq₀, hsub⟩
    · exact absurd h Bool.false_ne_true
    have hO' : IsOpen (U₀ ∩ (P \ {q.point.val})ᶜ) := hU₀.inter (hP _ sdiff_subset).isOpen_compl
    obtain ⟨K, hK, hKc, hKO⟩ :=
      exists_mem_nhds_isClosed_subset (hO'.mem_nhds ⟨hq₀, fun h ↦ h.2 rfl⟩)
    have hKP : K ∩ P ⊆ {q.point.val} := fun z hz ↦ by_contra fun h ↦ (hKO hz.1).2 ⟨hz.2, h⟩
    have hint : interior K ∩ P ⊆ {q.point.val} := fun z hz ↦ hKP ⟨interior_subset hz.1, hz.2⟩
    have hqK : q.point.val ∈ K := mem_of_mem_nhds hK
    refine ⟨tube B p₀ p₁ false q K, mem_of_superset ((isOpen_tube B p₀ p₁ false q isOpen_interior
      (mem_interior_iff_mem_nhds.mpr hK) hint).mem_nhds (mem_insert _ _)) ?_, ?_, ?_⟩
    · rintro w (rfl | ⟨d, z, hz, rfl⟩)
      · exact mem_insert _ _
      · exact Or.inr ⟨d, z, interior_subset hz, rfl⟩
    · refine isClosed_of_subset_preimage_project B p₀ p₁ hKc
        (tube_subset_preimage_project B p₀ p₁ false q hqK)
        (fun h ↦ q.ne (Subtype.ext (hKP ⟨h, p₀.property⟩).symm)) (fun r hr hrK ↦ hr ?_)
        fun d ↦ ?_
      · obtain rfl := PortBouquet.Other.ext_val p₀ (hKP ⟨hrK, r.point.property⟩)
        exact mem_insert _ _
      · have : copy B p₀ p₁ false d ⁻¹' tube B p₀ p₁ false q K = K := by
          ext y
          constructor
          · rintro (h | ⟨e, z, hz, he⟩)
            · rw [(copy_eq_shared_iff B p₀ p₁ false).mp h]
              exact hqK
            · have : y = z := by simpa using congrArg (project B p₀ p₁ false) he
              exact this ▸ hz
          · exact fun hy ↦ Or.inr ⟨d, y, hy, rfl⟩
        rw [this]
        exact hKc
    · rintro _ (rfl | ⟨d, z, hz, rfl⟩)
      · exact hOs hxO
      · exact hOs (hsub d z (hKO hz).1)
  · have hO' : IsOpen (copy B p₀ p₁ false b ⁻¹' O ∩ Pᶜ) :=
      ((continuous_copy B p₀ p₁ false b).isOpen_preimage _ hOo).inter
        (hP P Subset.rfl).isOpen_compl
    obtain ⟨K, hK, hKc, hKO⟩ := exists_mem_nhds_isClosed_subset (hO'.mem_nhds ⟨hxO, hyP⟩)
    refine ⟨copy B p₀ p₁ false b '' K, mem_of_superset ((open_copy B p₀ p₁ false b isOpen_interior
      fun z hz ↦ (hKO (interior_subset hz)).2).mem_nhds
        ⟨y, mem_interior_iff_mem_nhds.mpr hK, rfl⟩) (image_mono interior_subset), ?_, ?_⟩
    · refine isClosed_of_subset_preimage_project B p₀ p₁ hKc ?_
        (fun h ↦ (hKO h).2 p₀.property) (fun r _ h ↦ (hKO h).2 r.point.property) fun d ↦ ?_
      · rintro _ ⟨z, hz, rfl⟩
        simpa using hz
      · have : copy B p₀ p₁ false d ⁻¹' (copy B p₀ p₁ false b '' K) = {z | d = b ∧ z ∈ K} := by
          ext z
          constructor
          · rintro ⟨k, hk, he⟩
            obtain ⟨rfl, rfl⟩ := sameCopy B p₀ p₁ false he (hKO hk).2
            exact ⟨rfl, hk⟩
          · rintro ⟨rfl, hz⟩
            exact ⟨z, hz, rfl⟩
        rw [this]
        exact isClosed_setOf_and hKc
    · rintro _ ⟨z, hz, rfl⟩
      exact hOs (hKO hz).1

/-- The product-collar bouquet of copies of a completely regular model along a set of ports all
of whose subsets are closed over a completely regular fibre is completely regular. -/
theorem completelyRegularSpace [Nonempty B] [CompletelyRegularSpace B]
    [CompletelyRegularSpace Y] (hP : ∀ s ⊆ P, IsClosed s) :
    CompletelyRegularSpace (Space B p₀ p₁ false) := by
  classical
  refine ⟨fun x F hF hxF ↦ ?_⟩
  have hFo : IsOpen Fᶜ := hF.isOpen_compl
  rcases cases_point B p₀ p₁ false x with ⟨b, rfl⟩ | ⟨q, rfl⟩ | ⟨b, y, hyP, rfl⟩
  · obtain ⟨U₀, V₀, hU₀, hV₀, hp₀, hb₀, hsub⟩ := hFo.2.1 b hxF
    obtain ⟨g, hg, hgb, hg1⟩ := CompletelyRegularSpace.completely_regular b V₀ᶜ
      hV₀.isClosed_compl (not_not.mpr hb₀)
    have hO' : IsOpen (U₀ ∩ (P \ {p₀.val})ᶜ) := hU₀.inter (hP _ sdiff_subset).isOpen_compl
    obtain ⟨K, hK, hKc, hKO⟩ :=
      exists_mem_nhds_isClosed_subset (hO'.mem_nhds ⟨hp₀, fun h ↦ h.2 rfl⟩)
    obtain ⟨ψ, hψ, hψp, hψ1⟩ := CompletelyRegularSpace.completely_regular p₀.val (interior K)ᶜ
      isOpen_interior.isClosed_compl (not_not.mpr (mem_interior_iff_mem_nhds.mpr hK))
    have hψK : ∀ z ∉ K, ψ z = 1 := fun z hz ↦ hψ1 fun h ↦ hz (interior_subset h)
    have hqK : ∀ q : Other p₀, q.point.val ∉ K := fun q h ↦
      (hKO h).2 ⟨q.point.property, fun h' ↦ q.ne (Subtype.ext h')⟩
    have hp : ∀ e, max (g e) (ψ p₀.val) = g e := fun e ↦ by
      rw [hψp]
      exact max_eq_left nonneg'
    have hq : ∀ e (q : Other p₀), max (g e) (ψ q.point.val) = 1 := fun e q ↦ by
      rw [hψK _ (hqK q)]
      exact max_eq_right le_one'
    refine ⟨labelFun B p₀ p₁ false g (fun _ ↦ 1) (fun e z ↦ max (g e) (ψ z)),
      continuous_labelFun B p₀ p₁ hp hq (fun e ↦ continuous_const.max hψ)
        (fun d ↦ ((hg.comp continuous_fst).max (hψ.comp continuous_snd)).continuousAt)
        (fun q ↦ ⟨Kᶜ, hKc.isOpen_compl, hqK q, fun e z hz ↦ by
          rw [hψK z hz]
          exact max_eq_right le_one'⟩) hP, hgb, ?_⟩
    intro w hw
    obtain ⟨d, z, rfl⟩ := exists_copy B p₀ p₁ false w
    rw [labelFun_copy B p₀ p₁ false hp hq]
    by_cases hd : d ∈ V₀
    · by_cases hz : z ∈ interior K
      · exact absurd hw (hsub d hd z (hKO (interior_subset hz)).1)
      · rw [hψ1 hz]
        exact max_eq_right le_one'
    · rw [hg1 hd]
      exact max_eq_left le_one'
  · rcases hFo.2.2 q hxF with ⟨h, -⟩ | ⟨U₀, hU₀, hq₀, hsub⟩
    · exact absurd h Bool.false_ne_true
    obtain ⟨ψ, hψ, hψq, hψ1⟩ := CompletelyRegularSpace.completely_regular q.point.val
      (U₀ ∩ (P \ {q.point.val})ᶜ)ᶜ (hU₀.inter (hP _ sdiff_subset).isOpen_compl).isClosed_compl
      (not_not.mpr ⟨hq₀, fun h ↦ h.2 rfl⟩)
    refine ⟨ψ ∘ project B p₀ p₁ false, hψ.comp (continuous_project B p₀ p₁ false),
      by simpa using hψq, ?_⟩
    intro w hw
    obtain ⟨d, z, rfl⟩ := exists_copy B p₀ p₁ false w
    rw [comp_apply, project_copy]
    by_contra hne
    exact hsub d z (not_not.mp fun h ↦ hne (hψ1 h)).1 hw
  · have hO' : IsOpen (copy B p₀ p₁ false b ⁻¹' Fᶜ ∩ Pᶜ) :=
      ((continuous_copy B p₀ p₁ false b).isOpen_preimage _ hFo).inter
        (hP P Subset.rfl).isOpen_compl
    obtain ⟨K, hK, hKc, hKO⟩ := exists_mem_nhds_isClosed_subset (hO'.mem_nhds ⟨hxF, hyP⟩)
    obtain ⟨φ, hφ, hφy, hφ1⟩ := CompletelyRegularSpace.completely_regular y (interior K)ᶜ
      isOpen_interior.isClosed_compl (not_not.mpr (mem_interior_iff_mem_nhds.mpr hK))
    have hφK : ∀ z ∉ K, φ z = 1 := fun z hz ↦ hφ1 fun h ↦ hz (interior_subset h)
    have h1 : ∀ e (z : Y), z ∉ K → (if e = b then φ z else 1) = 1 := fun e z hz ↦ by
      split_ifs
      · exact hφK z hz
      · rfl
    have hp₀K : p₀.val ∉ K := fun h ↦ (hKO h).2 p₀.property
    refine ⟨labelFun B p₀ p₁ false (fun _ ↦ 1) (fun _ ↦ 1) (fun e z ↦ if e = b then φ z else 1),
      continuous_labelFun B p₀ p₁ (fun e ↦ h1 e _ hp₀K)
        (fun e q ↦ h1 e _ fun h ↦ (hKO h).2 q.point.property) (fun e ↦ by
          split_ifs
          · exact hφ
          · exact continuous_const)
        (fun d ↦ (continuousAt_const : ContinuousAt (fun _ : B × Y ↦ (1 : I)) _).congr ?_)
        (fun q ↦ ⟨Kᶜ, hKc.isOpen_compl, fun h ↦ (hKO h).2 q.point.property,
          fun e z hz ↦ h1 e z hz⟩) hP, ?_, ?_⟩
    · filter_upwards [prod_mem_nhds univ_mem (hKc.isOpen_compl.mem_nhds hp₀K)] with w hw
      exact (h1 w.1 w.2 hw.2).symm
    · rw [labelFun_copy B p₀ p₁ false (fun e ↦ h1 e _ hp₀K)
        (fun e q ↦ h1 e _ fun h ↦ (hKO h).2 q.point.property)]
      simpa using hφy
    · intro w hw
      obtain ⟨d, z, rfl⟩ := exists_copy B p₀ p₁ false w
      rw [labelFun_copy B p₀ p₁ false (fun e ↦ h1 e _ hp₀K)
        (fun e q ↦ h1 e _ fun h ↦ (hKO h).2 q.point.property)]
      split_ifs with hd
      · subst hd
        by_cases hz : z ∈ interior K
        · exact absurd hw (hKO (interior_subset hz)).1
        · exact hφ1 hz
      · rfl

end Separation

end SharpBouquet

end TopologyByExample
