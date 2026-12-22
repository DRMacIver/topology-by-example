/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.SparseTwin007
import all TopologyByExample.Theorems.PointGames

/-!
# Limit points for faces of the Cantor cube

Let `C` be the power of the two-point space indexed by the functions `a : ℕ → ℕ`, and let
`cen n` be a dense sequence in `C`. The face `face n m` consists of all points agreeing with
`cen n` at the coordinates `a` with `a n ≤ m`. For fixed `n` these faces shrink to `cen n`. We add
points `top n m` converging to `cen n` as `m → ∞`. A neighbourhood of `top n m` has a trace on `C`
that is large in the sense of a given rule, and in particular dense in the face.

For every rule the space is hemicompact, compactly coherent, nowhere locally compact, sober,
semiregular and strongly Choquet.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CubeFaces

/-- The Cantor cube indexed by functions on the natural numbers. -/
abbrev Cube : Type := (ℕ → ℕ) → Bool

private theorem separable_cube : SeparableSpace Cube := by
  classical
  refine OpenProblems.Solutions.CompactAbelian.separableSpace_pi_of_injective
    (A := ℕ → ℕ) (fun a k ↦ decide (a k.unpair.1 = k.unpair.2)) fun a b h ↦ funext fun i ↦ ?_
  simpa [eq_comm] using congrFun h (Nat.pair i (a i))

instance : SeparableSpace Cube := separable_cube

/-- The centres: a dense sequence in the cube. -/
def cen : ℕ → Cube := denseSeq Cube

theorem denseRange_cen : DenseRange cen := denseRange_denseSeq _

/-- The points agreeing with a centre at all coordinates that are small at a given index. -/
def face (n m : ℕ) : Set Cube := {y | ∀ a : ℕ → ℕ, a n ≤ m → y a = cen n a}

theorem cen_mem_face (n m : ℕ) : cen n ∈ face n m := fun _ _ ↦ rfl

theorem face_anti {n j m : ℕ} (h : m ≤ j) : face n j ⊆ face n m :=
  fun _ hy a ha ↦ hy a (ha.trans h)

/-- The points agreeing with a given one at finitely many coordinates. -/
def cyl (x : Cube) (F : Finset (ℕ → ℕ)) : Set Cube := {y | ∀ a ∈ F, y a = x a}

theorem mem_cyl_self (x : Cube) (F : Finset (ℕ → ℕ)) : x ∈ cyl x F := fun _ _ ↦ rfl

theorem isClopen_coord (a : ℕ → ℕ) (b : Bool) : IsClopen {y : Cube | y a = b} :=
  (isClopen_discrete {b}).preimage (continuous_apply a)

theorem isClopen_cyl (x : Cube) (F : Finset (ℕ → ℕ)) : IsClopen (cyl x F) := by
  have : cyl x F = ⋂ a ∈ F, {y : Cube | y a = x a} := by ext; simp [cyl]
  rw [this]
  exact isClopen_biInter_finset fun a _ ↦ isClopen_coord a _

theorem cyl_anti (x : Cube) {F G : Finset (ℕ → ℕ)} (h : F ⊆ G) : cyl x G ⊆ cyl x F :=
  fun _ hy a ha ↦ hy a (h ha)

theorem exists_cyl {x : Cube} {O : Set Cube} (hO : IsOpen O) (hx : x ∈ O) :
    ∃ F, cyl x F ⊆ O := by
  obtain ⟨I, u, hu, hI⟩ := isOpen_pi_iff.mp hO x hx
  exact ⟨I, fun y hy ↦ hI fun a ha ↦ by rw [hy a ha]; exact (hu a ha).2⟩

open scoped Classical in
/-- Change one coordinate of a point. -/
def put (y : Cube) (a : ℕ → ℕ) (b : Bool) : Cube := Function.update y a b

@[simp] theorem put_same (y : Cube) (a : ℕ → ℕ) (b : Bool) : put y a b a = b := by
  classical exact Function.update_self ..

theorem put_ne (y : Cube) {a c : ℕ → ℕ} (h : c ≠ a) (b : Bool) : put y a b c = y c := by
  classical exact Function.update_of_ne h ..

theorem put_mem_cyl {x y : Cube} {F : Finset (ℕ → ℕ)} (hy : y ∈ cyl x F) {a : ℕ → ℕ}
    (ha : a ∉ F) (b : Bool) : put y a b ∈ cyl x F := fun c hc ↦ by
  rw [put_ne _ (ne_of_mem_of_not_mem hc ha)]
  exact hy c hc

theorem put_mem_face {y : Cube} {n m : ℕ} (hy : y ∈ face n m) {a : ℕ → ℕ}
    (ha : m < a n) (b : Bool) : put y a b ∈ face n m := fun c hc ↦ by
  rw [put_ne _ (by rintro rfl; omega)]
  exact hy c hc

/-- A coordinate with prescribed value at one index and large values elsewhere. -/
def coord (n m t : ℕ) : ℕ → ℕ := fun i ↦ if i = n then m else t

theorem coord_same (n m t : ℕ) : coord n m t n = m := ite_eq_left rfl

theorem coord_ne {n i : ℕ} (h : i ≠ n) (m t : ℕ) : coord n m t i = t := ite_eq_right h

theorem coord_injective (n m : ℕ) : Function.Injective (coord n m) := fun s t h ↦ by
  simpa [coord] using congrFun h (n + 1)

/-- Infinitely many members of a family lie outside a finite set. -/
theorem exists_large {f : ℕ → ℕ → ℕ} (hf : Function.Injective f) (F : Finset (ℕ → ℕ)) (M : ℕ) :
    ∃ t ≥ M, f t ∉ F := by
  by_contra! h
  exact (Ici_infinite M) ((F.finite_toSet.preimage hf.injOn).subset h)

/-- The constant coordinate. -/
def con (l : ℕ) : ℕ → ℕ := fun _ ↦ l

theorem con_injective : Function.Injective con := fun _ _ h ↦ congrFun h 0

theorem isClosed_face (n m : ℕ) : IsClosed (face n m) := by
  have : face n m = ⋂ (a : ℕ → ℕ) (_ : a n ≤ m), {y : Cube | y a = cen n a} := by
    ext; simp [face]
  rw [this]
  exact isClosed_iInter fun a ↦ isClosed_iInter fun _ ↦ (isClopen_coord a _).isClosed

theorem eventually_face_subset {O : Set Cube} (hO : IsOpen O) {n : ℕ} (h : cen n ∈ O) :
    ∀ᶠ m in atTop, face n m ⊆ O := by
  obtain ⟨F, hF⟩ := exists_cyl hO h
  filter_upwards [eventually_ge_atTop (F.sup fun a ↦ a n)] with m hm y hy
  exact hF fun a ha ↦ hy a ((Finset.le_sup (f := fun a : ℕ → ℕ ↦ a n) ha).trans hm)

/-- A set is thick in a face if its trace is dense in the face. -/
def Thick (T : Set Cube) (n m : ℕ) : Prop := face n m ⊆ closure (T ∩ face n m)

theorem thick_iff {T : Set Cube} {n m : ℕ} : Thick T n m ↔
    ∀ W, IsOpen W → (W ∩ face n m).Nonempty → (W ∩ (T ∩ face n m)).Nonempty :=
  ⟨fun h W hW ⟨_, hy, hf⟩ ↦ mem_closure_iff.mp (h hf) W hW hy,
    fun h _ hf ↦ mem_closure_iff.mpr fun W hW hy ↦ h W hW ⟨_, hy, hf⟩⟩

theorem Thick.mono {S T : Set Cube} {n m : ℕ} (h : Thick S n m) (hs : S ⊆ T) : Thick T n m :=
  h.trans (closure_mono (inter_subset_inter_left _ hs))

theorem thick_of_subset {T : Set Cube} {n m : ℕ} (h : face n m ⊆ T) : Thick T n m :=
  fun _ hy ↦ subset_closure ⟨h hy, hy⟩

theorem Thick.inter {S T : Set Cube} {n m : ℕ} (hS : Thick S n m) (ho : IsOpen S)
    (hT : Thick T n m) : Thick (S ∩ T) n m := by
  refine thick_iff.mpr fun W hW hn ↦ ?_
  obtain ⟨y, hy, hyS, hyf⟩ := thick_iff.mp hS W hW hn
  obtain ⟨z, hz, hzT, hzf⟩ := thick_iff.mp hT (W ∩ S) (hW.inter ho) ⟨y, ⟨hy, hyS⟩, hyf⟩
  exact ⟨z, hz.1, ⟨hz.2, hzT⟩, hzf⟩

theorem Thick.nonempty {T : Set Cube} {n m : ℕ} (h : Thick T n m) :
    (T ∩ face n m).Nonempty := by
  simpa using thick_iff.mp h univ isOpen_univ ⟨_, trivial, cen_mem_face n m⟩

/-- An open set meeting a face contains infinitely many points of it. -/
theorem infinite_inter_face {W : Set Cube} (hW : IsOpen W) {n m : ℕ}
    (h : (W ∩ face n m).Nonempty) : (W ∩ face n m).Infinite := by
  obtain ⟨y, hy, hf⟩ := h
  obtain ⟨F, hF⟩ := exists_cyl hW hy
  have hi : Function.Injective fun a : ℕ → ℕ ↦ put y a (!y a) := fun a b hab ↦ by
    by_contra hne
    simpa [put_ne _ hne] using congrFun hab a
  have hinf : (con '' Ioi m \ F).Infinite :=
    ((Ioi_infinite m).image con_injective.injOn).sdiff F.finite_toSet
  refine (hinf.image hi.injOn).mono ?_
  rintro _ ⟨_, ⟨⟨l, hl, rfl⟩, hlF⟩, rfl⟩
  exact ⟨hF (put_mem_cyl (mem_cyl_self y F) hlF _), put_mem_face hf hl _⟩

theorem thick_compl_finite {T : Set Cube} (hT : T.Finite) (n m : ℕ) : Thick Tᶜ n m := by
  refine thick_iff.mpr fun W hW hn ↦ ?_
  obtain ⟨y, hy, hyT⟩ := (infinite_inter_face hW hn).exists_notMem_finite hT
  exact ⟨y, hy.1, hyT, hy.2⟩

theorem exists_coord (n m k j : ℕ) (h : k = n → j < m) (F : Finset (ℕ → ℕ)) (M : ℕ) :
    ∃ t ≥ M, coord n m t ∉ F ∧ coord n m t n = m ∧ j < coord n m t k := by
  obtain ⟨t, ht, htF⟩ := exists_large (coord_injective n m) F (max M (j + 1))
  refine ⟨t, by omega, htF, coord_same .., ?_⟩
  by_cases hk : k = n
  · rw [hk, coord_same]
    exact h hk
  · rw [coord_ne hk]
    omega

theorem thick_compl_face (n m k j : ℕ) (h : k = n → j < m) : Thick (face n m)ᶜ k j := by
  refine thick_iff.mpr fun W hW ⟨y, hy, hf⟩ ↦ ?_
  obtain ⟨F, hF⟩ := exists_cyl hW hy
  obtain ⟨t, -, htF, hn, hk⟩ := exists_coord n m k j h F 0
  refine ⟨put y (coord n m t) (!cen n (coord n m t)), hF (put_mem_cyl (mem_cyl_self y F) htF _),
    fun h ↦ ?_, put_mem_face hf hk _⟩
  simpa using h _ hn.le

/-- A rule prescribing which open subsets of the cube are large at a limit point. -/
structure Rule where
  /-- The large sets at the limit point with the given indices. -/
  big : ℕ → ℕ → Set Cube → Prop
  thick : ∀ {n m T}, big n m T → Thick T n m
  mono : ∀ {n m S T}, big n m S → S ⊆ T → big n m T
  inter : ∀ {n m S T}, IsOpen S → IsOpen T → big n m S → big n m T → big n m (S ∩ T)
  of_subset : ∀ {n m T}, face n m ⊆ T → big n m T
  compl_finite : ∀ {T}, T.Finite → ∀ n m, big n m Tᶜ
  compl_face : ∀ n m, big n m (face n (m + 1))ᶜ
  /-- A large open set contains countably many points of the face that determine large subsets. -/
  exists_seq : ∀ {n m O}, IsOpen O → big n m O → ∃ p : ℕ → Cube, (∀ l, p l ∈ face n m) ∧
    ∀ T, IsOpen T → T ⊆ O → (∀ l, p l ∈ O → p l ∈ T) → big n m T

/-- The cube together with a limit point for every face. -/
inductive Points (R : Rule) : Type
  /-- The points of the cube. -/
  | pt (y : Cube) : Points R
  /-- The limit point of a face. -/
  | top (n m : ℕ) : Points R

open Points

variable {R : Rule}

theorem pt_injective : Function.Injective (pt : Cube → Points R) := fun _ _ h ↦ by injection h

/-- The set with given trace on the cube and given limit points. -/
def cut (T : Set Cube) (J : ℕ → ℕ → Prop) : Set (Points R) :=
  {z | match z with
    | pt y => y ∈ T
    | top n m => J n m}

@[simp] theorem pt_mem_cut {T : Set Cube} {J : ℕ → ℕ → Prop} {y : Cube} :
    (pt y : Points R) ∈ cut T J ↔ y ∈ T := Iff.rfl

@[simp] theorem top_mem_cut {T : Set Cube} {J : ℕ → ℕ → Prop} {n m : ℕ} :
    (top n m : Points R) ∈ cut T J ↔ J n m := Iff.rfl

/-- The limit points converge to the centres, and neighbourhoods of a limit point are large at
this point. -/
instance : TopologicalSpace (Points R) where
  IsOpen U := IsOpen (pt ⁻¹' U) ∧ (∀ n, pt (cen n) ∈ U → ∀ᶠ m in atTop, top n m ∈ U) ∧
    ∀ n m, top n m ∈ U → R.big n m (pt ⁻¹' U)
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ by simp, fun _ _ _ ↦ R.of_subset fun _ _ ↦ trivial⟩
  isOpen_inter U V hU hV := ⟨hU.1.inter hV.1,
    fun n h ↦ (hU.2.1 n h.1).and (hV.2.1 n h.2),
    fun n m h ↦ R.inter hU.1 hV.1 (hU.2.2 n m h.1) (hV.2.2 n m h.2)⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun n ⟨U, hU, h⟩ ↦ ((hS U hU).2.1 n h).mono fun m hm ↦ ⟨U, hU, hm⟩,
      fun n m ⟨U, hU, h⟩ ↦ R.mono ((hS U hU).2.2 n m h) (preimage_mono (subset_sUnion_of_mem hU))⟩
    rw [preimage_sUnion]
    exact isOpen_biUnion fun U hU ↦ (hS U hU).1

theorem isOpen_iff {U : Set (Points R)} : IsOpen U ↔ IsOpen (pt ⁻¹' U) ∧
    (∀ n, pt (cen n) ∈ U → ∀ᶠ m in atTop, top n m ∈ U) ∧
    ∀ n m, top n m ∈ U → R.big n m (pt ⁻¹' U) := Iff.rfl

theorem isClosed_iff {A : Set (Points R)} : IsClosed A ↔ IsClosed (pt ⁻¹' A) ∧
    (∀ n, pt (cen n) ∉ A → ∀ᶠ m in atTop, top n m ∉ A) ∧
    ∀ n m, top n m ∉ A → R.big n m (pt ⁻¹' A)ᶜ := by
  rw [← isOpen_compl_iff, isOpen_iff, preimage_compl, isOpen_compl_iff]
  rfl

theorem continuous_pt : Continuous (pt : Cube → Points R) := continuous_def.mpr fun _ h ↦ h.1

theorem tendsto_top (n : ℕ) : Tendsto (top n) atTop (𝓝 (pt (cen n) : Points R)) :=
  tendsto_nhds.mpr fun _ hU h ↦ hU.2.1 n h

/-- Limit points whose faces lie in an open set may be added to it. -/
theorem isOpen_cut {T : Set Cube} (hT : IsOpen T) {A : Set (Points R)} (hA : IsOpen A)
    (h : T ⊆ pt ⁻¹' A) : IsOpen (cut T fun n m ↦ face n m ⊆ T ∧ top n m ∈ A : Set (Points R)) :=
  ⟨hT, fun n hn ↦ (eventually_face_subset hT hn).and (hA.2.1 n (h hn)),
    fun _ _ h ↦ R.of_subset h.1⟩

/-- A further limit point may be added if the trace is thick in its face. -/
theorem isOpen_cut_insert {T : Set Cube} (hT : IsOpen T) {A : Set (Points R)} (hA : IsOpen A)
    (h : T ⊆ pt ⁻¹' A) {n m : ℕ} (ht : R.big n m T) :
    IsOpen (cut T fun k j ↦ (k = n ∧ j = m) ∨ (face k j ⊆ T ∧ top k j ∈ A) : Set (Points R)) :=
  ⟨hT, fun _ hk ↦ ((isOpen_cut hT hA h).2.1 _ hk).mono fun _ h ↦ .inr h, fun _ _ h ↦ by
    rcases h with ⟨rfl, rfl⟩ | h
    · exact ht
    · exact R.of_subset h.1⟩

/-- A closed subset of the cube with thick complement is closed. -/
theorem isClosed_image {C : Set Cube} (hC : IsClosed C) (h : ∀ n m, R.big n m Cᶜ) :
    IsClosed (pt '' C : Set (Points R)) := by
  have hp : pt ⁻¹' (pt '' C : Set (Points R)) = C := preimage_image_eq _ pt_injective
  refine isClosed_iff.mpr ⟨by rwa [hp], fun _ _ ↦ by simp, fun n m _ ↦ by rw [hp]; exact h n m⟩

/-- The limit points of faces meeting a closed set complete it to a closed set. -/
theorem isClosed_hull {C : Set Cube} (hC : IsClosed C) :
    IsClosed (cut C fun n m ↦ (face n m ∩ C).Nonempty : Set (Points R)) := by
  refine isClosed_iff.mpr ⟨hC, fun n hn ↦ ?_, fun n m h ↦ R.of_subset fun y hy hyC ↦
    h ⟨y, hy, hyC⟩⟩
  filter_upwards [eventually_face_subset hC.isOpen_compl hn] with m hm
  rintro ⟨y, hy, hyC⟩
  exact hm hy hyC

theorem isClosed_tops {D : Set (Points R)} (hp : ∀ y, pt y ∉ D)
    (h : ∀ n, ∀ᶠ m in atTop, top n m ∉ D) :
    IsClosed D := by
  have he : pt ⁻¹' D = ∅ := eq_empty_of_forall_notMem hp
  exact isClosed_iff.mpr ⟨by rw [he]; exact isClosed_empty, fun n _ ↦ h n,
    fun n m _ ↦ R.of_subset fun y _ ↦ hp y⟩

/-- A set with finite trace is closed if it satisfies the condition at the centres. -/
theorem isClosed_of_finite {D : Set (Points R)} (hD : (pt ⁻¹' D).Finite)
    (h : ∀ n, pt (cen n) ∉ D → ∀ᶠ m in atTop, top n m ∉ D) : IsClosed D :=
  isClosed_iff.mpr ⟨hD.isClosed, h, fun n m _ ↦ R.compl_finite hD n m⟩

/-- The open set given by an open subset of the cube and the limit points of the faces in it. -/
def box (O : Set Cube) : Set (Points R) := cut O fun n m ↦ face n m ⊆ O

theorem isOpen_box {O : Set Cube} (hO : IsOpen O) : IsOpen (box O : Set (Points R)) :=
  ⟨hO, fun _ hn ↦ eventually_face_subset hO hn, fun _ _ h ↦ R.of_subset h⟩

theorem disjoint_box {O : Set Cube} : Disjoint (box O : Set (Points R)) (box Oᶜ) := by
  refine disjoint_left.mpr fun z ↦ ?_
  cases z with
  | pt y => exact fun h h' ↦ h' h
  | top n m => exact fun h h' ↦ h' (cen_mem_face n m) (h (cen_mem_face n m))

instance : T1Space (Points R) where
  t1 x := by
    cases x with
    | pt y =>
      rw [← image_singleton]
      exact isClosed_image isClosed_singleton (R.compl_finite (finite_singleton y))
    | top k j =>
      refine isClosed_tops (by simp) fun n ↦ ?_
      filter_upwards [eventually_gt_atTop j] with m hm
      rintro h
      simp only [mem_singleton_iff, top.injEq] at h
      omega

/-! ### The compact sets -/

/-- The cube and the limit points of the faces around the first centres. -/
def stage (N : ℕ) : Set (Points R) := cut univ fun n _ ↦ n < N

theorem stage_eq (N : ℕ) :
    (stage N : Set (Points R)) = range pt ∪ ⋃ n < N, insert (pt (cen n)) (range (top n)) := by
  ext x
  cases x <;> simp [stage]

theorem isCompact_stage (N : ℕ) : IsCompact (stage N : Set (Points R)) := by
  rw [stage_eq]
  exact (isCompact_range continuous_pt).union
    ((finite_Iio N).isCompact_biUnion fun n _ ↦ (tendsto_top n).isCompact_insert_range)

theorem monotone_stage : Monotone (stage : ℕ → Set (Points R)) := fun M N h x ↦ by
  cases x with
  | pt y => exact fun _ ↦ trivial
  | top n m => exact fun hn : n < M ↦ hn.trans_le h

theorem isClosed_of_stages {A : Set (Points R)}
    (h : ∀ n, IsClosed ((Subtype.val : ↥(stage n : Set (Points R)) → Points R) ⁻¹' A)) :
    IsClosed A := by
  choose F hF hFA using fun n ↦ isClosed_induced_iff.mp (h n)
  have hm {n : ℕ} {x : Points R} (hx : x ∈ stage n) : x ∈ F n ↔ x ∈ A :=
    Set.ext_iff.mp (hFA n) ⟨x, hx⟩
  have hp (n : ℕ) : pt ⁻¹' F n = pt ⁻¹' A := ext fun y ↦ hm (n := n) (x := pt y) trivial
  refine isClosed_iff.mpr ⟨hp 0 ▸ (isClosed_iff.mp (hF 0)).1, fun n hn ↦ ?_, fun n m hn ↦ ?_⟩
  · have h1 : pt (cen n) ∉ F (n + 1) := fun h ↦ hn ((hm (x := pt (cen n)) trivial).mp h)
    exact ((isClosed_iff.mp (hF (n + 1))).2.1 n h1).mono fun m h2 h3 ↦
      h2 ((hm (Nat.lt_succ_self n)).mpr h3)
  · rw [← hp (n + 1)]
    exact (isClosed_iff.mp (hF (n + 1))).2.2 n m fun h ↦
      hn ((hm (Nat.lt_succ_self n)).mp h)

/-- The stages detect closed sets. -/
theorem kOmega : CompactTests.KOmega false (Points R) where
  out := ⟨stage, monotone_stage, isCompact_stage, by simp, by
    refine eq_univ_of_forall fun x ↦ mem_iUnion.mpr ?_
    cases x with
    | pt y => exact ⟨0, trivial⟩
    | top n m => exact ⟨n + 1, Nat.lt_succ_self n⟩, fun _ ↦ isClosed_of_stages⟩

theorem exists_stage {K : Set (Points R)} (hK : IsCompact K) : ∃ N, K ⊆ stage N := by
  classical
  let j (n : ℕ) : ℕ := if h : ∃ m, top n m ∈ K then h.choose else 0
  have hj {n m : ℕ} (h : top n m ∈ K) : top n (j n) ∈ K := by
    have h' : ∃ m, top n m ∈ K := ⟨m, h⟩
    simp only [j, dite_eq_left h']
    exact h'.choose_spec
  let D (M : ℕ) : Set (Points R) := cut ∅ fun n m ↦ M ≤ n ∧ m = j n
  have hD (M : ℕ) : IsClosed (D M) := isClosed_tops (fun _ h ↦ h) fun n ↦ by
    filter_upwards [eventually_gt_atTop (j n)] with m hm h
    exact hm.ne' h.2
  have hmono : Monotone fun M ↦ (D M)ᶜ := fun M N h ↦ compl_subset_compl.mpr fun x ↦ by
    cases x with
    | pt y => exact id
    | top n m => exact fun hx ↦ ⟨h.trans hx.1, hx.2⟩
  obtain ⟨M, hM⟩ := hK.elim_directed_cover (fun M ↦ (D M)ᶜ) (fun M ↦ (hD M).isOpen_compl)
    (fun x _ ↦ mem_iUnion.mpr (by
      cases x with
      | pt y => exact ⟨0, fun h ↦ h⟩
      | top n m => exact ⟨n + 1, fun h ↦ absurd h.1 (by omega)⟩)) hmono.directed_le
  refine ⟨M, fun x hx ↦ ?_⟩
  cases x with
  | pt y => trivial
  | top n m => exact lt_of_not_ge fun h ↦ hM (hj hx) ⟨h, rfl⟩

theorem exists_cen {O : Set Cube} (hO : IsOpen O) (hne : O.Nonempty) (N : ℕ) :
    ∃ n ≥ N, cen n ∈ O := by
  obtain ⟨n, hn⟩ := denseRange_cen.exists_mem_open hO hne
  obtain ⟨w, hw, hw'⟩ := (infinite_inter_face hO ⟨_, hn, cen_mem_face n 0⟩).exists_notMem_finite
    ((finite_Iio N).image cen)
  obtain ⟨k, hk, hkN⟩ := denseRange_cen.exists_mem_open
    (hO.sdiff ((finite_Iio N).image cen).isClosed) ⟨w, hw.1, hw'⟩
  exact ⟨k, not_lt.mp fun h ↦ hkN ⟨k, h, rfl⟩, hk⟩

instance : NowhereLocallyCompactSpace (Points R) where
  out K hK := by
    by_contra hne
    obtain ⟨N, hN⟩ := exists_stage hK
    obtain ⟨z, hz⟩ := ne_empty_iff_nonempty.mp hne
    have ho := isOpen_iff.mp (isOpen_interior (s := K))
    obtain ⟨y, hy⟩ : (pt ⁻¹' interior K).Nonempty := by
      cases z with
      | pt y => exact ⟨y, hz⟩
      | top n m => exact (R.thick (ho.2.2 n m hz)).nonempty.left
    obtain ⟨n, hnN, hn⟩ := exists_cen ho.1 ⟨y, hy⟩ N
    obtain ⟨m, hm⟩ := (ho.2.1 n hn).exists
    exact (not_lt.mpr hnN) (hN (interior_subset hm))

/-- Every irreducible closed set is a point. -/
instance : SoberSpace (Points R) where
  sober {S} hi hc := by
    have hs : (pt ⁻¹' S).Subsingleton := fun x hx y hy ↦ by
      by_contra hne
      obtain ⟨a, ha⟩ := Function.ne_iff.mp hne
      have hO := isClopen_coord a (x a)
      obtain ⟨z, -, h1, h2⟩ := hi.2 _ _ (isOpen_box hO.isOpen) (isOpen_box hO.compl.isOpen)
        ⟨pt x, hx, rfl⟩ ⟨pt y, hy, fun h ↦ ha h.symm⟩
      exact disjoint_left.mp disjoint_box h1 h2
    suffices h : ∃ x ∈ S, S ⊆ {x} by
      obtain ⟨x, hx, hxS⟩ := h
      exact ⟨x, by
        rw [IsGenericPoint, closure_singleton]
        exact (singleton_subset_iff.mpr hx).antisymm hxS⟩
    by_cases ht : ∃ n m, top n m ∈ S
    · obtain ⟨n, m, h⟩ := ht
      refine ⟨_, h, ?_⟩
      have hD : IsClosed (S \ {top n m}) := isClosed_of_finite
        (hs.finite.subset fun _ h ↦ h.1) fun k hk ↦
          ((isClosed_iff.mp hc).2.1 k fun h ↦ hk ⟨h, by simp⟩).mono fun _ h h' ↦ h h'.1
      refine (isPreirreducible_iff_isClosed_union_isClosed.mp hi.2 _ _ hD isClosed_singleton
        fun z hz ↦ ?_).resolve_left fun h' ↦ (h' h).2 rfl
      by_cases hz' : z = top n m
      · exact .inr hz'
      · exact .inl ⟨hz, hz'⟩
    · push Not at ht
      obtain ⟨x, hx⟩ := hi.1
      refine ⟨x, hx, fun z hz ↦ ?_⟩
      rcases x with x | ⟨n, m⟩
      · rcases z with z | ⟨n, m⟩
        · exact congrArg pt (hs hz hx)
        · exact absurd hz (ht n m)
      · exact absurd hx (ht n m)

/-! ### Semiregularity -/

/-- It suffices to shrink a neighbourhood to an open set whose closure has small interior. -/
theorem semiregularSpace_of_shrink (h : ∀ (x : Points R) (U : Set (Points R)), IsOpen U → x ∈ U →
    ∃ V, IsOpen V ∧ x ∈ V ∧ interior (closure V) ⊆ U) : SemiregularSpace (Points R) where
  isTopologicalBasis := isTopologicalBasis_of_isOpen_of_nhds
    (fun _ hs ↦ by rw [← show interior (closure _) = _ from hs]; exact isOpen_interior)
    fun x U hx hU ↦ by
      obtain ⟨V, hV, hxV, hs⟩ := h x U hU hx
      exact ⟨_, interior_closure_idem, hV.subset_interior_closure hxV, hs⟩

/-- A bound beyond which the limit points around a centre lie in an open set. -/
theorem exists_bound {U : Set (Points R)} (hU : IsOpen U) :
    ∃ g : ℕ → ℕ, ∀ n, pt (cen n) ∈ U → ∀ m ≥ g n, top n m ∈ U := by
  have h (n : ℕ) : ∃ g, pt (cen n) ∈ U → ∀ m ≥ g, top n m ∈ U := by
    by_cases hn : pt (cen n) ∈ U
    · obtain ⟨g, hg⟩ := eventually_atTop.mp (hU.2.1 n hn)
      exact ⟨g, fun _ ↦ hg⟩
    · exact ⟨0, fun h ↦ absurd h hn⟩
  choose g hg using h
  exact ⟨g, hg⟩

/-- The closure of an open set lies in the hull of a closed set containing its trace. -/
theorem closure_cut_subset {T C : Set Cube} (hC : IsClosed C) (h : T ⊆ C) {J : ℕ → ℕ → Prop}
    (hJ : ∀ n m, J n m → (face n m ∩ C).Nonempty) :
    closure (cut T J : Set (Points R)) ⊆ cut C fun n m ↦ (face n m ∩ C).Nonempty := by
  refine closure_minimal (fun z ↦ ?_) (isClosed_hull hC)
  cases z with
  | pt y => exact fun hy ↦ h hy
  | top n m => exact hJ n m

theorem shrink_pt {x : Cube} {U : Set (Points R)} (hU : IsOpen U) (hx : pt x ∈ U) :
    ∃ V, IsOpen V ∧ pt x ∈ V ∧ interior (closure V) ⊆ U := by
  classical
  obtain ⟨F, hF⟩ := exists_cyl hU.1 hx
  obtain ⟨g, hg⟩ := exists_bound hU
  let C := cyl x (insert g F)
  have hC : IsClopen C := isClopen_cyl _ _
  have hCU : C ⊆ pt ⁻¹' U := (cyl_anti x (Finset.subset_insert _ _)).trans hF
  refine ⟨_, isOpen_cut hC.isOpen hU hCU, mem_cyl_self _ _, fun z hz ↦ ?_⟩
  have hs := closure_cut_subset (R := R) hC.isClosed Subset.rfl
    (J := fun n m ↦ face n m ⊆ C ∧ top n m ∈ U)
    fun n m h ↦ ⟨_, cen_mem_face n m, h.1 (cen_mem_face n m)⟩
  cases z with
  | pt y => exact hCU (hs (interior_subset hz))
  | top n m =>
    have ht : Thick C n m := (R.thick ((isOpen_iff.mp isOpen_interior).2.2 n m hz)).mono
      fun y hy ↦ hs (interior_subset hy)
    have hf : face n m ⊆ C :=
      ht.trans (closure_minimal inter_subset_left hC.isClosed)
    refine hg n (hCU (hf (cen_mem_face n m))) m (not_lt.mp fun hlt ↦ ?_)
    have h1 := hf (cen_mem_face n m) g (Finset.mem_insert_self _ _)
    have h2 := hf (put_mem_face (cen_mem_face n m) hlt (!x g)) g (Finset.mem_insert_self _ _)
    simp at h2

/-- Coordinates with a prescribed value at one index that grow elsewhere and avoid a countable
set. -/
theorem exists_avoiding {S : Set (ℕ → ℕ)} (hS : S.Countable) (n m : ℕ) (g : ℕ → ℕ) :
    ∃ b : ℕ → ℕ → ℕ, ∀ l, b l ∉ S ∧ b l n = m ∧ ∀ i ≠ n, l ≤ b l i ∧ g i ≤ b l i := by
  have h (l : ℕ) : ∃ b : ℕ → ℕ, b ∉ S ∧ b n = m ∧ ∀ i ≠ n, l ≤ b i ∧ g i ≤ b i := by
    obtain ⟨e, he⟩ := countable_iff_exists_subset_range.mp hS
    refine ⟨fun i ↦ if i = n then m else l + g i + (∑ k ∈ Finset.range (i + 1), e k i) + 1,
      fun hb ↦ ?_, by simp, fun i hi ↦ by simp only [hi, ↓reduceIte]; omega⟩
    obtain ⟨k, hk⟩ := he hb
    have h1 := congrFun hk (n + k + 1)
    have h2 : e k (n + k + 1) ≤ ∑ j ∈ Finset.range (n + k + 1 + 1), e j (n + k + 1) :=
      Finset.single_le_sum (f := fun j ↦ e j (n + k + 1)) (fun _ _ ↦ Nat.zero_le _)
        (Finset.mem_range.mpr (by omega))
    simp only [show n + k + 1 ≠ n by omega, ↓reduceIte] at h1
    omega
  choose b hb using h
  exact ⟨b, hb⟩

/-- Copy the coordinates that are small at an index from the centre. -/
def proj (n m : ℕ) (y : Cube) : Cube := fun a ↦ if a n ≤ m then cen n a else y a

theorem continuous_proj (n m : ℕ) : Continuous (proj n m) := by
  refine continuous_pi fun a ↦ ?_
  by_cases h : a n ≤ m
  · simpa only [proj, h, ↓reduceIte] using continuous_const
  · simpa only [proj, h, ↓reduceIte] using continuous_apply a

theorem proj_mem_face (n m : ℕ) (y : Cube) : proj n m y ∈ face n m := fun _ h ↦ ite_eq_left h

theorem proj_eq_self {n m : ℕ} {y : Cube} (h : y ∈ face n m) : proj n m y = y := by
  ext1 a
  by_cases ha : a n ≤ m
  · rw [h a ha]
    exact ite_eq_left ha
  · exact ite_eq_right ha

/-- A thin open subset of a given open set. It contains the members of a given sequence of points
of a face that lie in the open set, and every open subset of its closure is dense in few faces. -/
theorem exists_thin {O : Set Cube} (hO : IsOpen O) {n m : ℕ} {p : ℕ → Cube}
    (hp : ∀ l, p l ∈ face n m) (g : ℕ → ℕ) :
    ∃ T, IsOpen T ∧ T ⊆ O ∧ (∀ l, p l ∈ O → p l ∈ T) ∧ ∀ Q, IsOpen Q → Q ⊆ closure T → Q ⊆ O ∧
      ∀ k j, Thick Q k j → (k = n → m ≤ j) ∧ (k ≠ n → g k ≤ j ∧ cen k ∈ O) := by
  classical
  have hF (l : ℕ) : ∃ F, p l ∈ O → cyl (p l) F ⊆ O := by
    by_cases h : p l ∈ O
    · obtain ⟨F, hF⟩ := exists_cyl hO h
      exact ⟨F, fun _ ↦ hF⟩
    · exact ⟨∅, fun h' ↦ absurd h' h⟩
  choose F hF using hF
  obtain ⟨b, hb⟩ := exists_avoiding (S := ⋃ l, (F l : Set (ℕ → ℕ)))
    (countable_iUnion fun l ↦ (F l).countable_toSet) n m g
  have hbF (l e : ℕ) : b l ∉ F e := fun h ↦ (hb l).1 (mem_iUnion.mpr ⟨e, h⟩)
  -- Thinner and thinner parts of the cylinders around the given points.
  let B (l : ℕ) : Set Cube := {y | p l ∈ O ∧ y ∈ cyl (p l) (F l)}
  have hBO (l : ℕ) : B l ⊆ O := fun y hy ↦ hF l hy.1 hy.2
  have hBc (l : ℕ) : IsClopen (B l) := by
    by_cases h : p l ∈ O
    · have : B l = cyl (p l) (F l) := by ext; simp [B, h]
      exact this ▸ isClopen_cyl _ _
    · have : B l = ∅ := by ext; simp [B, h]
      exact this ▸ isClopen_empty
  let T : Set Cube := ⋃ l, B l ∩ ⋂ e ∈ Finset.range (l + 1), {y | y (b e) = cen n (b e)}
  have hTo : IsOpen T := isOpen_iUnion fun l ↦ (hBc l).isOpen.inter
    (isClopen_biInter_finset fun e _ ↦ isClopen_coord (b e) _).isOpen
  have hTO : T ⊆ O := iUnion_subset fun l ↦ inter_subset_left.trans (hBO l)
  have hT0 : closure T ⊆ {y | y (b 0) = cen n (b 0)} :=
    closure_minimal (iUnion_subset fun l y hy ↦ mem_iInter₂.mp hy.2 0 (by simp))
      (isClopen_coord _ _).isClosed
  refine ⟨T, hTo, hTO, fun l hl ↦ mem_iUnion.mpr ⟨l, ⟨hl, mem_cyl_self _ _⟩,
    mem_iInter₂.mpr fun e _ ↦ hp l _ (hb e).2.1.le⟩, fun Q hQ hQT ↦ ?_⟩
  -- A point of `Q` differing from the centre at the coordinate `b l` lies in an early cylinder.
  have early (l : ℕ) : Q ∩ {y | y (b l) ≠ cen n (b l)} ⊆ ⋃ e ∈ Iio l, B e := by
    have ho : IsOpen {y : Cube | y (b l) ≠ cen n (b l)} := (isClopen_coord _ _).compl.isOpen
    have hc : IsClosed (⋃ e ∈ Iio l, B e) :=
      (finite_Iio l).isClosed_biUnion fun e _ ↦ (hBc e).isClosed
    refine fun y hy ↦ closure_minimal ?_ hc (ho.inter_closure ⟨hy.2, hQT hy.1⟩)
    rintro z ⟨hz, hzT⟩
    obtain ⟨e, he, he'⟩ := mem_iUnion.mp hzT
    refine mem_iUnion₂.mpr ⟨e, ?_, he⟩
    by_contra h
    exact hz (mem_iInter₂.mp he' l (Finset.mem_range.mpr (by simp at h; omega)))
  have unput {y : Cube} {l : ℕ} {c : Bool} (h : put y (b l) c ∈ ⋃ e ∈ Iio l, B e) : y ∈ O := by
    obtain ⟨e, -, he, hy⟩ := mem_iUnion₂.mp h
    refine hBO e ⟨he, fun a ha ↦ ?_⟩
    rw [← hy a ha, put_ne _ (ne_of_mem_of_not_mem ha (hbF l e))]
  have hbinj : ∀ G : Finset (ℕ → ℕ), ∃ l, b l ∉ G := fun G ↦ by
    refine ⟨G.sup (fun a ↦ a (n + 1)) + 1, fun h ↦ ?_⟩
    have h1 := Finset.le_sup (f := fun a : ℕ → ℕ ↦ a (n + 1)) h
    have h2 := ((hb (G.sup (fun a ↦ a (n + 1)) + 1)).2.2 (n + 1) (by omega)).1
    omega
  have hQO : Q ⊆ O := fun y hy ↦ by
    obtain ⟨G, hG⟩ := exists_cyl hQ hy
    obtain ⟨l, hl⟩ := hbinj G
    exact unput (l := l) (c := !cen n (b l))
      (early l ⟨hG (put_mem_cyl (mem_cyl_self _ _) hl _), by simp⟩)
  refine ⟨hQO, fun k j ht ↦ ?_⟩
  have h0 : b 0 k ≤ j := by
    by_contra hl
    obtain ⟨w, h1, h2, -⟩ := thick_iff.mp ht {y | y (b 0) ≠ cen n (b 0)}
      (isClopen_coord _ _).compl.isOpen ⟨put (cen k) (b 0) (!cen n (b 0)), by simp,
        put_mem_face (cen_mem_face k j) (not_le.mp hl) _⟩
    exact h1 (hT0 (hQT h2))
  refine ⟨fun hk ↦ by rw [← (hb 0).2.1, ← hk]; exact h0, fun hkn ↦
    ⟨((hb 0).2.2 k hkn).2.trans h0, ?_⟩⟩
  have hl : j < b (j + 1) k := ((hb (j + 1)).2.2 k hkn).1
  refine unput (l := j + 1) (c := !cen n (b (j + 1))) ?_
  have hc : IsClosed (⋃ e ∈ Iio (j + 1), B e) :=
    (finite_Iio _).isClosed_biUnion fun e _ ↦ (hBc e).isClosed
  refine closure_minimal (early (j + 1)) hc (mem_closure_iff.mpr fun W hW hy ↦ ?_)
  obtain ⟨w, hw, hwQ, -⟩ := thick_iff.mp ht (W ∩ {y | y (b (j + 1)) ≠ cen n (b (j + 1))})
    (hW.inter (isClopen_coord _ _).compl.isOpen)
    ⟨_, ⟨hy, by simp⟩, put_mem_face (cen_mem_face k j) hl _⟩
  exact ⟨w, hw.1, hwQ, hw.2⟩

theorem shrink_top {n m : ℕ} {U : Set (Points R)} (hU : IsOpen U) (hx : top n m ∈ U) :
    ∃ V, IsOpen V ∧ top n m ∈ V ∧ interior (closure V) ⊆ U := by
  let O : Set Cube := pt ⁻¹' U ∩ (face n (m + 1))ᶜ
  have hO : IsOpen O := hU.1.inter (isClosed_face _ _).isOpen_compl
  have hOt : R.big n m O := R.inter hU.1 (isClosed_face _ _).isOpen_compl (hU.2.2 n m hx)
    (R.compl_face n m)
  obtain ⟨g, hg⟩ := exists_bound hU
  obtain ⟨p, hp, hpO⟩ := R.exists_seq hO hOt
  obtain ⟨T, hTo, hTO, hpT, hQ⟩ := exists_thin hO hp g
  have hTU : T ⊆ pt ⁻¹' U := hTO.trans inter_subset_left
  have hTt : R.big n m T := hpO T hTo hTO hpT
  refine ⟨_, isOpen_cut_insert hTo hU hTU hTt, .inl ⟨rfl, rfl⟩, fun z hz ↦ ?_⟩
  have hs := closure_cut_subset (R := R) (T := T) isClosed_closure subset_closure
    (J := fun k j ↦ (k = n ∧ j = m) ∨ (face k j ⊆ T ∧ top k j ∈ U)) fun k j h ↦ by
      rcases h with ⟨rfl, rfl⟩ | h
      · obtain ⟨y, hy⟩ := (R.thick hTt).nonempty
        exact ⟨y, hy.2, subset_closure hy.1⟩
      · exact ⟨_, cen_mem_face k j, subset_closure (h.1 (cen_mem_face k j))⟩
  have ho := isOpen_iff.mp (isOpen_interior (X := Points R)
    (s := closure (cut T fun k j ↦ (k = n ∧ j = m) ∨ (face k j ⊆ T ∧ top k j ∈ U))))
  obtain ⟨hQO, hQk⟩ := hQ _ ho.1 fun y hy ↦ hs (interior_subset hy)
  cases z with
  | pt y => exact (hQO hz).1
  | top k j =>
    have ht := R.thick (ho.2.2 k j hz)
    obtain ⟨h1, h2⟩ := hQk k j ht
    by_cases hk : k = n
    · subst hk
      rcases (h1 rfl).eq_or_lt with rfl | hj
      · exact hx
      · obtain ⟨y, hy, hf⟩ := ht.nonempty
        exact absurd (face_anti hj hf) (hQO hy).2
    · exact hg k (h2 hk).2.1 j (h2 hk).1

instance : SemiregularSpace (Points R) :=
  semiregularSpace_of_shrink fun x U hU hx ↦ by
    cases x with
    | pt y => exact shrink_pt hU hx
    | top n m => exact shrink_top hU hx

/-! ### The strong Choquet game -/

/-- The conditions on a reply, given the previous move of the first player. -/
def Reply (W : Set (Points R)) (z : Points R) (U V : Set (Points R)) : Prop :=
  V ∈ 𝓝 z ∧ V ⊆ U ∧ (∀ n m, top n m ∈ V → top n m ≠ z → face n m ⊆ pt ⁻¹' interior V) ∧
    ((∀ n m, z = top n m → face n m ⊆ pt ⁻¹' interior W) →
      ∃ C, IsClosed C ∧ pt ⁻¹' V ⊆ C ∧ (C ⊆ pt ⁻¹' W ∨ C ⊆ pt ⁻¹' U))

theorem exists_reply (W : Set (Points R)) {z : Points R} {U : Set (Points R)} (hU : U ∈ 𝓝 z) :
    ∃ V, Reply W z U V := by
  have hz : z ∈ interior U := mem_interior_iff_mem_nhds.mpr hU
  have ho : IsOpen (interior U) := isOpen_interior
  cases z with
  | pt x =>
    obtain ⟨F, hF⟩ := exists_cyl ho.1 hz
    have hV := isOpen_cut (isClopen_cyl x F).isOpen ho hF
    refine ⟨_, hV.mem_nhds (mem_cyl_self x F), fun z hz ↦ ?_, fun n m h _ ↦ ?_, fun _ ↦
      ⟨_, (isClopen_cyl x F).isClosed, Subset.rfl, .inr (hF.trans (preimage_mono interior_subset))⟩⟩
    · cases z with
      | pt y => exact interior_subset (hF hz)
      | top n m => exact interior_subset hz.2
    · rw [hV.interior_eq]
      exact h.1
  | top k j =>
    obtain ⟨O, hO, hOt, hOC⟩ : ∃ O, IsOpen O ∧ R.big k j O ∧
        ((∀ n m, (top k j : Points R) = top n m → face n m ⊆ pt ⁻¹' interior W) →
          ∃ C, IsClosed C ∧ O ⊆ C ∧ C ⊆ pt ⁻¹' W) := by
      by_cases h : ∀ n m, (top k j : Points R) = top n m → face n m ⊆ pt ⁻¹' interior W
      · obtain ⟨O, hO, hfO, hOW⟩ := normal_exists_closure_subset (isClosed_face k j)
          (isOpen_interior (s := W)).1 (h k j rfl)
        exact ⟨O, hO, R.of_subset hfO, fun _ ↦
          ⟨_, isClosed_closure, subset_closure, hOW.trans (preimage_mono interior_subset)⟩⟩
      · exact ⟨univ, isOpen_univ, R.of_subset (subset_univ _), fun h' ↦ absurd h' h⟩
    have hT : IsOpen (O ∩ pt ⁻¹' interior U) := hO.inter ho.1
    have hV := isOpen_cut_insert hT ho inter_subset_right (R.inter hO ho.1 hOt (ho.2.2 k j hz))
    refine ⟨_, hV.mem_nhds (.inl ⟨rfl, rfl⟩), fun z hz' ↦ ?_, fun n m h hne ↦ ?_, fun h ↦ ?_⟩
    · cases z with
      | pt y => exact interior_subset hz'.2
      | top n m =>
        rcases hz' with ⟨rfl, rfl⟩ | h
        · exact interior_subset hz
        · exact interior_subset h.2
    · rw [hV.interior_eq]
      rcases h with ⟨rfl, rfl⟩ | h
      · exact absurd rfl hne
      · exact h.1
    · obtain ⟨C, hC, hOC, hCW⟩ := hOC h
      exact ⟨C, hC, inter_subset_left.trans hOC, .inl hCW⟩

instance : StronglyChoquetSpace (Points R) where
  out := by
    classical
    have he (W : Set (Points R)) (p : Points R × Set (Points R)) :
        ∃ V, p.2 ∈ 𝓝 p.1 → Reply W p.1 p.2 V := by
      by_cases h : p.2 ∈ 𝓝 p.1
      · obtain ⟨V, hV⟩ := exists_reply W h
        exact ⟨V, fun _ ↦ hV⟩
      · exact ⟨∅, fun h' ↦ absurd h' h⟩
    choose S hS using he
    let prev (n : ℕ) (t : Fin n → Points R × Set (Points R)) : Set (Points R) :=
      match n with
      | 0 => univ
      | n + 1 => (t (Fin.last n)).2
    refine ⟨fun n t p ↦ S (prev n t) p, fun n t p h ↦ ⟨(hS _ p h).1, (hS _ p h).2.1⟩,
      fun p hp hs ↦ ?_⟩
    have hr (n : ℕ) := hS (prev n (past p n)) (p n) (hp n)
    have hanti : Antitone fun n ↦ (p n).2 :=
      antitone_nat_of_succ_le fun n ↦ (hs n).trans (hr n).2.1
    by_cases hfin : ∃ N, ∀ n ≥ N, (p (n + 1)).1 = (p n).1
    · obtain ⟨N, hN⟩ := hfin
      have hc (n : ℕ) : (p (N + n)).1 = (p N).1 := by
        induction n with
        | zero => rfl
        | succ n ih => exact (hN (N + n) (by omega)).trans ih
      refine ⟨(p N).1, fun n ↦ hanti (Nat.le_add_left n N) ?_⟩
      rw [← hc n]
      exact mem_of_mem_nhds (hp _)
    · push Not at hfin
      have hne (n : ℕ) : (pt ⁻¹' (p n).2).Nonempty := by
        have hz := mem_interior_iff_mem_nhds.mpr (hp n)
        rcases h : (p n).1 with y | ⟨k, j⟩
        · rw [h] at hz
          exact ⟨y, interior_subset (s := (p n).2) hz⟩
        · obtain ⟨y, hy, -⟩ := (R.thick ((isOpen_iff.mp isOpen_interior).2.2 k j (h ▸ hz))).nonempty
          exact ⟨y, interior_subset (s := (p n).2) hy⟩
      obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
        (fun n ↦ closure (pt ⁻¹' (p n).2))
        (fun n ↦ closure_mono (preimage_mono (hanti (Nat.le_succ n))))
        (fun n ↦ (hne n).closure) isClosed_closure.isCompact fun _ ↦ isClosed_closure
      rw [mem_iInter] at hy
      refine ⟨pt y, fun n ↦ ?_⟩
      obtain ⟨i, hi, hpi⟩ := hfin n
      obtain ⟨C, hC, hVC, hCU⟩ := (hr (i + 1)).2.2.2 fun k j h ↦ by
        have hmem : top k j ∈ S (prev i (past p i)) (p i) :=
          h ▸ hs i (mem_of_mem_nhds (hp (i + 1)))
        exact ((hr i).2.2.1 k j hmem (h ▸ hpi)).trans fun _ h ↦
          interior_mono (hr i).2.1 h
      have hyC : y ∈ C := closure_minimal ((preimage_mono (hs (i + 1))).trans hVC) hC (hy (i + 2))
      rcases hCU with h | h
      · exact hanti hi (h hyC)
      · exact hanti (hi.trans (Nat.le_succ i)) (h hyC)

end TopologyByExample.CubeFaces
