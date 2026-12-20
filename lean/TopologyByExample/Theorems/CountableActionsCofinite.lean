/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableActionsPoint

/-!
# The orbit of a cofinite point

Permutations of the points whose open neighbourhoods are all cofinite
extend by the identity in a T₁ space. A countable or periodic group
therefore forces this set to be finite. In a cofinite-point extension,
the orbit of the new point is then finite and its stabiliser recovers
the original group.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.CofinitePoint

variable {X : Type*} [TopologicalSpace X]

/-- Points all of whose open neighbourhoods are cofinite. -/
def centres (X : Type*) [TopologicalSpace X] : Set X :=
  {x | ∀ U : Set X, IsOpen U → x ∈ U → Uᶜ.Finite}

private theorem centre_image (e : X ≃ₜ X) {x : X} (hx : x ∈ centres X) :
    e x ∈ centres X := by
  intro U hu h
  have hf := hx _ (hu.preimage e.continuous) h
  exact (hf.preimage e.symm.injective.injOn).subset
    (fun z hz he ↦ hz (by simpa using (show e (e.symm z) ∈ U from he)))

private theorem point_centre : point ∈ centres (CofinitePoint X) :=
  fun _ hu hp ↦ (isOpen_iff'.mp hu).2 hp

private theorem centre_base {x : X} (hx : base x ∈ centres (CofinitePoint X)) :
    x ∈ centres X := by
  intro U hu h
  have hf := hx _ (openEmbedding.isOpenMap _ hu) (mem_image_of_mem _ h)
  refine (hf.preimage base_injective.injOn).subset ?_
  rintro z hz ⟨w, hw, he⟩
  exact hz (base_injective he ▸ hw)

private theorem centres_extension (h : (centres X).Finite) :
    (centres (CofinitePoint X)).Finite := by
  refine ((h.image base).insert point).subset ?_
  rintro (_ | x) hx
  · exact mem_insert _ _
  exact mem_insert_of_mem _ (mem_image_of_mem _ (centre_base hx))

variable [T1Space X]

private theorem continuous_outside (f : Equiv.Perm X)
    (h : ∀ x ∉ centres X, f x = x) : Continuous f := by
  apply continuous_def.mpr
  intro U hu
  by_cases hn : (U ∩ centres X).Nonempty
  · obtain ⟨x, hx, hc⟩ := hn
    exact isClosed_compl_iff.mp ((hc _ hu hx).preimage f.injective.injOn).isClosed
  have he : f ⁻¹' U = U := by
    ext x
    constructor
    · intro hx
      have hf := h (f x) (fun ht ↦ hn ⟨_, hx, ht⟩)
      exact f.injective hf ▸ (show f x ∈ U from hx)
    · intro hx
      exact show f x ∈ U from (h _ (fun ht ↦ hn ⟨_, hx, ht⟩)).symm ▸ hx
  rwa [he]

open Classical in
private noncomputable def permute (σ : Equiv.Perm (centres X)) : X ≃ₜ X :=
  let f := σ.extendDomain (Equiv.refl (centres X))
  { toEquiv := f
    continuous_toFun := continuous_outside f fun _ hn ↦
      Equiv.Perm.extendDomain_apply_not_subtype _ _ hn
    continuous_invFun := continuous_outside f.symm fun _ hn ↦
      Equiv.Perm.extendDomain_apply_not_subtype σ.symm (Equiv.refl (centres X)) hn }

private theorem permute_value (σ : Equiv.Perm (centres X)) (x : centres X) :
    permute σ x = (σ x).val := by
  classical
  exact Equiv.Perm.extendDomain_apply_image σ (Equiv.refl (centres X)) x

private theorem finite_centres_of_countable (h : CountableHomeomorphismGroup X) :
    (centres X).Finite := by
  let : TopologicalSpace (centres X) := ⊥
  have : DiscreteTopology (centres X) := ⟨rfl⟩
  have := h.out
  have hi : Injective (fun e : centres X ≃ₜ centres X ↦ permute e.toEquiv) := by
    intro f g he
    refine Homeomorph.ext fun x ↦ Subtype.ext ?_
    exact ((permute_value f.toEquiv x).symm.trans (congrArg (fun u : X ≃ₜ X ↦ u x) he)).trans
      (permute_value g.toEquiv x)
  have : CountableHomeomorphismGroup (centres X) := ⟨hi.countable⟩
  exact Set.finite_coe_iff.mp HomeoGroups.discrete_countableHomeo_finite

private theorem finite_centres_of_torsion (h : TorsionHomeomorphismGroup X) :
    (centres X).Finite := by
  let : TopologicalSpace (centres X) := ⊥
  have : DiscreteTopology (centres X) := ⟨rfl⟩
  have : TorsionHomeomorphismGroup (centres X) := by
    refine ⟨fun f ↦ ?_⟩
    obtain ⟨n, hn, he⟩ := h.out (permute f.toEquiv)
    have hs : Semiconj Subtype.val f (permute f.toEquiv) :=
      fun x ↦ (permute_value f.toEquiv x).symm
    refine ⟨n, hn, funext fun x ↦ Subtype.ext ?_⟩
    rw [hs.iterate_right, he]
    rfl
  exact Set.finite_coe_iff.mp HomeoGroups.discrete_torsionHomeo_finite

omit [T1Space X] in
private theorem cosets :
    ∃ u : centres (CofinitePoint X) → (X ≃ₜ X) →
        (CofinitePoint X ≃ₜ CofinitePoint X), Surjective (Function.uncurry u) := by
  classical
  let E := CofinitePoint X
  let f (y : centres E) : E ≃ₜ E :=
    if h : ∃ e : E ≃ₜ E, e point = y.val then h.choose else Homeomorph.refl E
  refine ⟨fun y k ↦ (extendHomeo k).trans (f y), ?_⟩
  intro e
  let y : centres E := ⟨e point, centre_image e point_centre⟩
  have hy : f y point = e point := by
    have h : ∃ g : E ≃ₜ E, g point = y.val := ⟨e, rfl⟩
    unfold f
    rw [dite_eq_left h]
    exact h.choose_spec
  obtain ⟨k, hk⟩ := exists_eq_extendHomeo (e.trans (f y).symm)
    ((f y).symm_apply_eq.mpr hy.symm)
  refine ⟨(y, k), ?_⟩
  change (extendHomeo k).trans (f y) = e
  rw [← hk]
  exact Homeomorph.ext fun z ↦ (f y).apply_symm_apply _

/-- Finiteness of the full group passes to the extension for T₁ spaces. -/
theorem finite_group (h : FiniteHomeomorphismGroup X) :
    FiniteHomeomorphismGroup (CofinitePoint X) := by
  have := h.out
  have := (centres_extension
    (finite_centres_of_countable (X := X) ⟨inferInstance⟩)).to_subtype
  obtain ⟨u, hu⟩ := cosets (X := X)
  exact ⟨Finite.of_surjective _ hu⟩

/-- Countability of the full group passes to the extension for T₁ spaces. -/
theorem countable_group (h : CountableHomeomorphismGroup X) :
    CountableHomeomorphismGroup (CofinitePoint X) := by
  have := h.out
  have := (centres_extension (finite_centres_of_countable h)).to_subtype
  obtain ⟨u, hu⟩ := cosets (X := X)
  exact ⟨hu.countable⟩

omit [T1Space X] in
private theorem iterate_homeo (e : X ≃ₜ X) (n : ℕ) :
    ∃ f : X ≃ₜ X, e^[n] = (f : X → X) := by
  induction n with
  | zero => exact ⟨Homeomorph.refl _, rfl⟩
  | succ n ih =>
    obtain ⟨f, hf⟩ := ih
    exact ⟨f.trans e, by rw [iterate_succ', hf]; rfl⟩

/-- Periodicity of the full group passes to the extension for T₁ spaces. -/
theorem torsion_group (h : TorsionHomeomorphismGroup X) :
    TorsionHomeomorphismGroup (CofinitePoint X) := by
  refine ⟨fun e ↦ ?_⟩
  have hc := centres_extension (finite_centres_of_torsion h)
  obtain ⟨m, n, hmn, he⟩ := hc.exists_lt_map_eq_of_forall_mem
    (f := fun j : ℕ ↦ e^[j] point) (by
      intro j
      obtain ⟨f, hf⟩ := iterate_homeo e j
      rw [hf]
      exact centre_image f point_centre)
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hmn.le
  rw [iterate_add_apply] at he
  have hp := (e.injective.iterate m) he.symm
  obtain ⟨u, hu⟩ := iterate_homeo e k
  rw [hu] at hp
  obtain ⟨g, rfl⟩ := exists_eq_extendHomeo u hp
  obtain ⟨j, hj, hg⟩ := h.out g
  refine ⟨k * j, Nat.mul_pos (by omega) hj, ?_⟩
  rw [iterate_mul, hu]
  funext z
  cases z with
  | point => exact iterate_fixed (extendHomeo_point g) j
  | base x => rw [iterate_extendHomeo, hg]; rfl

omit [T1Space X] in
private theorem open_finite (hf : (centres X).Finite)
    (ho : OpenOrbitsSpace (CofinitePoint X)) : Finite X := by
  have hc := (isOpen_iff'.mp (ho.out point)).2 ⟨Homeomorph.refl _, rfl⟩
  have hd : {z : CofinitePoint X | ∃ e : CofinitePoint X ≃ₜ CofinitePoint X,
      e point = z}.Finite := by
    refine (centres_extension hf).subset ?_
    rintro _ ⟨f, rfl⟩
    exact centre_image f point_centre
  have : Finite (CofinitePoint X) := finite_univ_iff.mp (by simpa using hd.union hc)
  exact Finite.of_injective base base_injective

/-- On a T₁ space with small group the added point can only have an open orbit
if the original space is finite. -/
theorem small_group :
    (FiniteHomeomorphismGroup X → FiniteHomeomorphismGroup (CofinitePoint X)) ∧
    (CountableHomeomorphismGroup X → CountableHomeomorphismGroup (CofinitePoint X)) ∧
    (TorsionHomeomorphismGroup X → TorsionHomeomorphismGroup (CofinitePoint X)) ∧
    (CountableHomeomorphismGroup X → OpenOrbitsSpace (CofinitePoint X) → Finite X) ∧
    (TorsionHomeomorphismGroup X → OpenOrbitsSpace (CofinitePoint X) → Finite X) :=
  ⟨finite_group, countable_group, torsion_group,
    fun h ↦ open_finite (finite_centres_of_countable h),
    fun h ↦ open_finite (finite_centres_of_torsion h)⟩

open Classical in
private noncomputable def swapCentres {a b : X} (ha : a ∈ centres X) (hb : b ∈ centres X) :
    X ≃ₜ X :=
  let f := Equiv.swap a b
  have hp : Continuous f := continuous_outside f fun z hz ↦
    Equiv.swap_apply_of_ne_of_ne (fun h ↦ hz (h.symm ▸ ha)) (fun h ↦ hz (h.symm ▸ hb))
  ⟨f, hp, by simpa [f] using hp⟩

private theorem orbit_iff (x y : X) :
    (∃ e : CofinitePoint X ≃ₜ CofinitePoint X, e (base x) = base y) ↔
    ∃ g : X ≃ₜ X, g x = y := by
  classical
  have : T1Space (CofinitePoint X) := t1Space_iff.mpr inferInstance
  constructor
  · rintro ⟨e, he⟩
    let s := swapCentres (centre_image e point_centre) point_centre
    have hsp : s (e point) = point := Equiv.swap_apply_left _ _
    have hsy : s (base y) = base y :=
      Equiv.swap_apply_of_ne_of_ne (by intro h; cases e.injective (he.trans h)) (by simp)
    obtain ⟨g, hg⟩ := exists_eq_extendHomeo (e.trans s) hsp
    refine ⟨g, base_injective ?_⟩
    rw [← extendHomeo_base, ← hg, Homeomorph.trans_apply, he, hsy]
  · rintro ⟨g, rfl⟩
    exact ⟨extendHomeo g, extendHomeo_base g x⟩

/-- The assignment of an old orbit to its extended orbit is injective. -/
theorem reflect_finite (h : FinitelyManyOrbitsSpace (CofinitePoint X)) :
    FinitelyManyOrbitsSpace X := by
  let q : Quotient (homeoOrbitSetoid X) → Quotient (homeoOrbitSetoid (CofinitePoint X)) :=
    Quotient.map base (fun x y ↦ (orbit_iff x y).mpr)
  have := h.out
  refine ⟨Finite.of_injective q ?_⟩
  intro A B
  induction A using Quotient.inductionOn with
  | _ x =>
    induction B using Quotient.inductionOn with
    | _ y =>
      intro he
      exact Quotient.sound ((orbit_iff x y).mp (Quotient.exact he))

/-- Open orbits of the extension restrict to open orbits of the original space. -/
theorem reflect_open (h : OpenOrbitsSpace (CofinitePoint X)) : OpenOrbitsSpace X := by
  refine ⟨fun x ↦ ?_⟩
  simp_rw [← orbit_iff]
  exact (h.out (base x)).preimage openEmbedding.continuous

namespace Double

local notation "D" X:max => CofinitePoint (CofinitePoint X)

omit [T1Space X] in
private theorem centre_inner : base point ∈ centres (D X) := by
  intro U hu hm
  have hf := (isOpen_iff'.mp (isOpen_iff'.mp hu).1).2 hm
  refine ((hf.image base).insert point).subset ?_
  rintro (_ | x) hx
  · exact mem_insert _ _
  exact mem_insert_of_mem _ ⟨x, hx, rfl⟩

private noncomputable def flip : D X ≃ₜ D X :=
  have : T1Space (D X) := t1Space_iff.mpr (t1Space_iff.mpr inferInstance)
  swapCentres point_centre centre_inner

private theorem flip_outer : flip (point : D X) = base point := by
  classical
  exact Equiv.swap_apply_left _ _

private theorem flip_inner : flip (base point : D X) = point := by
  classical
  exact Equiv.swap_apply_right _ _

private theorem flip_old (x : X) : flip (base (base x)) = base (base x) := by
  classical
  exact Equiv.swap_apply_of_ne_of_ne (by simp) (by simp)

private theorem reflect_fixed (h : HomeomorphismFixedPointProperty (D X)) :
    HomeomorphismFixedPointProperty X := by
  refine ⟨fun f ↦ ?_⟩
  obtain ⟨z, hz⟩ := h.out ((extendHomeo (extendHomeo f)).trans flip)
  cases z with
  | point => simp only [Homeomorph.trans_apply, extendHomeo_point, flip_outer] at hz; cases hz
  | base z =>
    cases z with
    | point =>
      simp only [Homeomorph.trans_apply, extendHomeo_base, extendHomeo_point, flip_inner] at hz
      cases hz
    | base x =>
      simp only [Homeomorph.trans_apply, extendHomeo_base, flip_old] at hz
      exact ⟨x, base_injective (base_injective hz)⟩

omit [T1Space X] in
private theorem compact_of_centre {x : X} (hx : x ∈ centres X) : CompactSpace X := by
  have ht : Filter.Tendsto (id : X → X) Filter.cofinite (𝓝 x) := by
    intro V hv
    obtain ⟨U, hs, hu, h⟩ := mem_nhds_iff.mp hv
    exact (hx U hu h).subset (compl_subset_compl.mpr hs)
  exact ⟨by simpa using ht.isCompact_insert_range_of_cofinite⟩

omit [T1Space X] in
private theorem noetherian (h : NoetherianSpace X) : NoetherianSpace (CofinitePoint X) := by
  refine noetherianSpace_iff_isCompact.mpr fun S ↦ ?_
  by_cases hp : point ∈ S
  · exact compact_of_mem hp
  have he : base '' (base ⁻¹' S) = S := by
    refine Subset.antisymm (image_preimage_subset _ _) ?_
    rintro (_ | x) hx
    · exact (hp hx).elim
    exact ⟨x, hx, rfl⟩
  rw [← he]
  exact (NoetherianSpace.isCompact _).image openEmbedding.continuous

omit [T1Space X] in
/-- Elementary topological properties of two successive cofinite-point extensions. -/
theorem basic :
    CompactSpace (D X) ∧
    (T1Space X → T1Space (D X)) ∧
    (T2Space (D X) → Finite X) ∧
    (PreconnectedSpace X → Finite X ∨ PreconnectedSpace (D X)) ∧
    (SeparableSpace X → SeparableSpace (D X)) ∧
    (SeparableSpace (D X) → SeparableSpace X) ∧
    (NoetherianSpace X → NoetherianSpace (D X)) ∧
    (Finite (D X) → Finite X) ∧
    (Finite X → Finite (D X)) := by
  refine ⟨compactSpace, fun h ↦ t1Space_iff.mpr (t1Space_iff.mpr h), ?_, ?_,
    fun h ↦ separable_iff.mpr (separable_iff.mpr h), fun h ↦ separable_iff.mp (separable_iff.mp h),
    fun h ↦ noetherian (noetherian h), fun h ↦ finite_iff.mp (finite_iff.mp h),
    fun h ↦ finite_iff.mpr (finite_iff.mpr h)⟩
  · intro ht
    have := t2Space_iff.mp ht
    have hp := (isOpen_iff'.mp (isOpen_discrete ({point} : Set (CofinitePoint X)))).2 rfl
    exact finite_univ_iff.mp ((hp.preimage base_injective.injOn).subset (by
      rintro x _ hz
      cases hz))
  intro h
  refine or_iff_not_imp_left.mpr fun hn ↦ ?_
  have : Infinite X := ⟨hn⟩
  have : Infinite (CofinitePoint X) := ⟨fun hf ↦ hn (finite_iff.mp hf)⟩
  have : PreconnectedSpace (CofinitePoint X) := preconnected
  exact preconnected

omit [T1Space X] in
/-- Group and orbit transfers that do not require recognition of the two added points. -/
theorem groups :
    (T1Space X → FiniteHomeomorphismGroup X → FiniteHomeomorphismGroup (D X)) ∧
    (FiniteHomeomorphismGroup (D X) → FiniteHomeomorphismGroup X) ∧
    (T1Space X → CountableHomeomorphismGroup X → CountableHomeomorphismGroup (D X)) ∧
    (CountableHomeomorphismGroup (D X) → CountableHomeomorphismGroup X) ∧
    (T1Space X → TorsionHomeomorphismGroup X → TorsionHomeomorphismGroup (D X)) ∧
    (TorsionHomeomorphismGroup (D X) → TorsionHomeomorphismGroup X) ∧
    (AbelianHomeomorphismGroup (D X) → AbelianHomeomorphismGroup X) ∧
    (T1Space X → HomeomorphismFixedPointProperty (D X) → HomeomorphismFixedPointProperty X) ∧
    (FinitelyManyOrbitsSpace X → FinitelyManyOrbitsSpace (D X)) ∧
    (T1Space X → FinitelyManyOrbitsSpace (D X) → FinitelyManyOrbitsSpace X) ∧
    (T1Space X → OpenOrbitsSpace (D X) → OpenOrbitsSpace X) ∧
    (T1Space X → OpenOrbitsSpace (D X) → CompactSpace X) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, fun _ ↦ reflect_fixed, fun h ↦
    finite_transversal (finite_transversal h), ?_, ?_, ?_⟩
  · intro h hf
    have := t1Space_iff.mpr h
    exact finite_group (finite_group hf)
  · intro h
    have : FiniteHomeomorphismGroup (CofinitePoint X) := finiteHomeomorphismGroup_of_extension
    exact finiteHomeomorphismGroup_of_extension
  · intro h hc
    have := t1Space_iff.mpr h
    exact countable_group (countable_group hc)
  · intro h
    have : CountableHomeomorphismGroup (CofinitePoint X) := countableHomeomorphismGroup_of_extension
    exact countableHomeomorphismGroup_of_extension
  · intro h ht
    have := t1Space_iff.mpr h
    exact torsion_group (torsion_group ht)
  · intro h
    have : TorsionHomeomorphismGroup (CofinitePoint X) := torsionHomeomorphismGroup_of_extension
    exact torsionHomeomorphismGroup_of_extension
  · intro h
    have : AbelianHomeomorphismGroup (CofinitePoint X) := abelianHomeomorphismGroup_of_extension
    exact abelianHomeomorphismGroup_of_extension
  · intro h ho
    have := t1Space_iff.mpr h
    exact reflect_finite (reflect_finite ho)
  · intro h ho
    have := t1Space_iff.mpr h
    exact reflect_open (reflect_open ho)
  intro h ho
  have := t1Space_iff.mpr h
  by_contra hn
  have he : centres X = ∅ := eq_empty_of_forall_notMem fun _ e ↦ hn (compact_of_centre e)
  have hf := open_finite (show (centres X).Finite by rw [he]; exact finite_empty)
    (reflect_open ho)
  exact hn inferInstance

private theorem action (hc : ∀ x, x ∉ centres X) (f : D X ≃ₜ D X) :
    ∃ u : X ≃ₜ X, (∀ x, f (base (base x)) = base (base (u x))) ∧
      ((f point = point ∧ f (base point) = base point) ∨
       (f point = base point ∧ f (base point) = point)) := by
  have fix (g : D X ≃ₜ D X) (hg : g point = point) :
      ∃ u : X ≃ₜ X, g = extendHomeo (extendHomeo u) := by
    obtain ⟨v, rfl⟩ := exists_eq_extendHomeo g hg
    have hv : v point = point := by
      cases he : v point with
      | point => rfl
      | base x => exact (hc x (centre_base (he ▸ centre_image v point_centre))).elim
    obtain ⟨u, rfl⟩ := exists_eq_extendHomeo v hv
    exact ⟨u, rfl⟩
  cases he : f point with
  | point =>
    obtain ⟨u, rfl⟩ := fix f he
    exact ⟨u, fun _ ↦ rfl, .inl ⟨rfl, rfl⟩⟩
  | base z =>
    cases z with
    | base x =>
      exact (hc x (centre_base (centre_base (he ▸ centre_image f point_centre)))).elim
    | point =>
      obtain ⟨u, hu⟩ := fix (f.trans flip) (by rw [Homeomorph.trans_apply, he, flip_inner])
      refine ⟨u, fun x ↦ flip.injective ?_, .inr ⟨rfl, flip.injective ?_⟩⟩
      · rw [flip_old]
        exact congrArg (fun g : D X ≃ₜ D X ↦ g (base (base x))) hu
      rw [flip_outer]
      exact congrArg (fun g : D X ≃ₜ D X ↦ g (base point)) hu

private theorem commute (hc : ∀ x, x ∉ centres X) (h : AbelianHomeomorphismGroup X) :
    AbelianHomeomorphismGroup (D X) := by
  refine ⟨fun f g ↦ Homeomorph.ext fun z ↦ ?_⟩
  obtain ⟨u, hu, hf⟩ := action hc f
  obtain ⟨v, hv, hg⟩ := action hc g
  simp only [Homeomorph.trans_apply]
  cases z with
  | point =>
    rcases hf with ⟨h₁, h₂⟩ | ⟨h₁, h₂⟩ <;>
      rcases hg with ⟨h₃, h₄⟩ | ⟨h₃, h₄⟩ <;> simp [h₁, h₂, h₃, h₄]
  | base z =>
    cases z with
    | point =>
      rcases hf with ⟨h₁, h₂⟩ | ⟨h₁, h₂⟩ <;>
        rcases hg with ⟨h₃, h₄⟩ | ⟨h₃, h₄⟩ <;> simp [h₁, h₂, h₃, h₄]
    | base x =>
      rw [hu, hv, hv, hu]
      exact congrArg (fun g : X ≃ₜ X ↦ base (base (g x))) (h.out u v)

section CompactOpen

attribute [local instance] compactOpenHomeoTopology

private theorem open_outer (z : D X) : IsOpen {f : D X ≃ₜ D X | f point = z} := by
  have : T1Space (D X) := t1Space_iff.mpr (t1Space_iff.mpr inferInstance)
  have : CompactSpace (CofinitePoint X) := compactSpace
  have hk : IsCompact ({point}ᶜ : Set (D X)) := by
    rw [← range_base]
    exact isCompact_range openEmbedding.continuous
  convert isOpen_setOf_mapsTo hk (isOpen_compl_singleton (x := z)) using 1
  ext f
  constructor
  · intro h x hx hz
    exact hx (f.injective (hz.trans h.symm))
  intro h
  by_contra hn
  exact h (show f.symm z ∈ ({point}ᶜ : Set (D X)) from fun he ↦
    hn (f.symm_apply_eq.mp he).symm) (f.apply_symm_apply _)

private theorem unique_centres [UniquelyHomogeneousSpace X] [Infinite X] :
    ∀ x, x ∉ centres X := by
  classical
  intro x hx
  obtain ⟨y, hy⟩ := exists_ne x
  obtain ⟨u, hu, _⟩ := UniquelyHomogeneousSpace.out x y
  have hc : y ∈ centres X := hu ▸ centre_image u hx
  obtain ⟨z, hz⟩ := (finite_singleton y).insert x |>.exists_notMem
  let s := swapCentres hx hc
  have hs : s z = z := Equiv.swap_apply_of_ne_of_ne
    (fun h ↦ hz (Or.inl h)) (fun h ↦ hz (Or.inr h))
  have he : s = Homeomorph.refl X :=
    (UniquelyHomogeneousSpace.out z z).unique hs rfl
  have he' : s x = y := Equiv.swap_apply_left _ _
  exact hy (he'.symm.trans (congrArg (fun k : X ≃ₜ X ↦ k x) he))

private theorem unique_discrete [UniquelyHomogeneousSpace X] [Infinite X] :
    CompactOpenHomeoGroup (D X) := by
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  have : T1Space (CofinitePoint X) := t1Space_iff.mpr inferInstance
  have : DiscreteTopology (D X ≃ₜ D X) := by
    apply discreteTopology_iff_isOpen_singleton.mpr
    intro f
    obtain ⟨u, hu, hf⟩ := action unique_centres f
    convert (open_outer (f point)).inter (isOpen_setOf_apply_base (base x) (base (u x))) using 1
    ext g
    constructor
    · rintro rfl
      exact ⟨rfl, hu x⟩
    rintro ⟨hp, hx⟩
    obtain ⟨v, hv, hg⟩ := action unique_centres g
    have h : v = u := (UniquelyHomogeneousSpace.out x (u x)).unique
      (base_injective (base_injective ((hv x).symm.trans hx))) rfl
    subst v
    refine Homeomorph.ext fun z ↦ ?_
    cases z with
    | point => exact hp
    | base z =>
      cases z with
      | base t => exact (hv t).trans (hu t).symm
      | point =>
        change g point = f point at hp
        rcases hf with ⟨h₁, h₂⟩ | ⟨h₁, h₂⟩ <;>
          rcases hg with ⟨h₃, h₄⟩ | ⟨h₃, h₄⟩ <;> simp_all
  exact ⟨continuous_of_discreteTopology, continuous_of_discreteTopology⟩

end CompactOpen

omit [T1Space X] in
/-- Abelian and uniquely homogeneous actions after two cofinite-point extensions. -/
theorem symmetric :
    (T1Space X → AbelianHomeomorphismGroup X → CompactSpace X ∨
      AbelianHomeomorphismGroup (D X)) ∧
    (T1Space X → HomogeneousSpace X → AbelianHomeomorphismGroup X → Finite X ∨
      AbelianHomeomorphismGroup (D X)) ∧
    (T1Space X → UniquelyHomogeneousSpace X → Finite X ∨ CompactOpenHomeoGroup (D X)) ∧
    (T1Space X → HomogeneousSpace X → OpenOrbitsSpace (D X) → HasCofiniteTopology X) := by
  refine ⟨fun _ h ↦ or_iff_not_imp_left.mpr fun hn ↦
    commute (fun _ e ↦ hn (compact_of_centre e)) h, ?_, ?_, ?_⟩
  · intro _ _ h
    refine or_iff_not_imp_left.mpr fun hn ↦ ?_
    have : Infinite X := ⟨hn⟩
    have : UniquelyHomogeneousSpace X := HomeoGroups.homogeneous_abelian_uniquelyHomogeneous
    exact commute unique_centres h
  · intro _ _
    refine or_iff_not_imp_left.mpr fun hn ↦ ?_
    have : Infinite X := ⟨hn⟩
    exact unique_discrete
  intro h _ ho
  have := t1Space_iff.mpr h
  exact alternatives.2.1 (reflect_open ho)

end Double

end TopologyByExample.CofinitePoint
