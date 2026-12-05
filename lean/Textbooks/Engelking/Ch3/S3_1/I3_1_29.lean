import Engelking.Glossary.Ch3
import Engelking.Ch1.S1_5.I1_5_3

open Set Topology

namespace Engelking

universe u

/-- A union of at most `κ` sets, each of size at most `κ`, has size at most `κ` (`κ` infinite). -/
private theorem card_iUnion_le_of_le {α : Type u} {ι : Type u} (f : ι → Set α) {κ : Cardinal.{u}}
    (hκ : Cardinal.aleph0 ≤ κ) (hι : Cardinal.mk ι ≤ κ) (hf : ∀ i, Cardinal.mk (f i) ≤ κ) :
    Cardinal.mk (⋃ i, f i) ≤ κ := by
  refine (Cardinal.mk_iUnion_le f).trans ?_
  calc Cardinal.mk ι * ⨆ i, Cardinal.mk (f i) ≤ κ * κ := mul_le_mul' hι (ciSup_le' hf)
    _ = κ := Cardinal.mul_eq_self hκ

/-- The base elements used at the points of `E`. -/
private def Bs {X : Type u} (B : X → Set (Set X)) (E : Set X) : Set (Set X) := ⋃ x : E, B x

/-- Points chosen (by the fixed choice function `pt`) for finite subfamilies of `Bs B E`
whose union is not the whole space. -/
private def chooseSet {X : Type u} (B : X → Set (Set X)) (pt : Set (Set X) → X) (E : Set X) :
    Set X :=
  pt '' {𝒰 | 𝒰 ⊆ Bs B E ∧ 𝒰.Finite ∧ ⋃₀ 𝒰 ≠ univ}

private def dset {X : Type u} (B : X → Set (Set X)) (pt : Set (Set X) → X) (E : Set X) :
    Set X :=
  E ∪ chooseSet B pt E

private theorem subset_dset {X : Type u} (B : X → Set (Set X)) (pt : Set (Set X) → X)
    (E : Set X) : E ⊆ dset B pt E := by
  unfold dset
  exact subset_union_left

private theorem card_Bs_le {X : Type u} {B : X → Set (Set X)} {κ : Cardinal.{u}}
    (hκ : Cardinal.aleph0 ≤ κ) (hB : ∀ x, Cardinal.mk (B x) ≤ κ) {E : Set X}
    (hE : Cardinal.mk E ≤ κ) : Cardinal.mk (Bs B E) ≤ κ :=
  card_iUnion_le_of_le (fun x : E => B x) hκ hE (fun x => hB x)

private theorem card_chooseSet_le {X : Type u} {B : X → Set (Set X)}
    {pt : Set (Set X) → X} {m : Cardinal.{u}} (hm : Cardinal.aleph0 ≤ m) {E : Set X}
    (hE : Cardinal.mk (Bs B E) ≤ 2 ^ m) : Cardinal.mk (chooseSet B pt E) ≤ 2 ^ m := by
  let g : {t : Set (↥(Bs B E)) // Cardinal.mk t ≤ m} → X :=
    fun t => pt (Subtype.val '' t.1)
  have hsub : chooseSet B pt E ⊆ Set.range g := by
    rintro p ⟨𝒰, ⟨h𝒰T, h𝒰fin, -⟩, rfl⟩
    have hval : (Subtype.val : ↥(Bs B E) → Set X) ''
        ((Subtype.val : ↥(Bs B E) → Set X) ⁻¹' 𝒰) = 𝒰 := by
      rw [Subtype.image_preimage_coe, Set.inter_eq_right.2 h𝒰T]
    have hfin : ((Subtype.val : ↥(Bs B E) → Set X) ⁻¹' 𝒰).Finite :=
      Set.Finite.preimage Subtype.val_injective.injOn h𝒰fin
    have hcard : Cardinal.mk ((Subtype.val : ↥(Bs B E) → Set X) ⁻¹' 𝒰) ≤ m :=
      (Cardinal.lt_aleph0_iff_set_finite.2 hfin).le.trans hm
    refine ⟨⟨_, hcard⟩, ?_⟩
    show pt (Subtype.val '' ((Subtype.val : ↥(Bs B E) → Set X) ⁻¹' 𝒰)) = pt 𝒰
    rw [hval]
  calc Cardinal.mk (chooseSet B pt E) ≤ Cardinal.mk (Set.range g) :=
        Cardinal.mk_le_mk_of_subset hsub
    _ ≤ Cardinal.mk {t : Set (↥(Bs B E)) // Cardinal.mk t ≤ m} := Cardinal.mk_range_le
    _ ≤ max (Cardinal.mk (↥(Bs B E))) Cardinal.aleph0 ^ m :=
        Cardinal.mk_bounded_set_le _ m
    _ ≤ (2 ^ m) ^ m := Cardinal.power_le_power_right
        (max_le hE (hm.trans (Cardinal.cantor m).le))
    _ = 2 ^ m := by rw [← Cardinal.power_mul, Cardinal.mul_eq_self hm]

private theorem card_dset_le {X : Type u} {B : X → Set (Set X)} {pt : Set (Set X) → X}
    {m : Cardinal.{u}} (hm : Cardinal.aleph0 ≤ m) (hB : ∀ x, Cardinal.mk (B x) ≤ m)
    {E : Set X} (hE : Cardinal.mk E ≤ 2 ^ m) : Cardinal.mk (dset B pt E) ≤ 2 ^ m := by
  have hκ : Cardinal.aleph0 ≤ 2 ^ m := hm.trans (Cardinal.cantor m).le
  have hBs := card_Bs_le hκ (fun x => (hB x).trans (Cardinal.cantor m).le) hE
  have hC := card_chooseSet_le (pt := pt) hm hBs
  unfold dset
  exact (Cardinal.mk_union_le _ _).trans ((add_le_add hE hC).trans
    (le_of_eq (Cardinal.add_eq_self hκ)))

/-- Closure of a set of size at most `2 ^ m` in a Hausdorff space whose points have bases of size
at most `m` has size at most `2 ^ m` (Theorem 1.5.3 applied to the closure). -/
private theorem card_closure_le {X : Type u} [TopologicalSpace X] [T2Space X]
    {B : X → Set (Set X)} {m : Cardinal.{u}}
    (hm : Cardinal.aleph0 ≤ m) (hBase : ∀ x, IsBaseAt x (B x))
    (hB : ∀ x, Cardinal.mk (B x) ≤ m) {D : Set X} (hD : Cardinal.mk D ≤ 2 ^ m) :
    Cardinal.mk (closure D) ≤ 2 ^ m := by
  have hchar : character (↥(closure D)) ≤ m := by
    rw [character_le_iff]
    intro x
    rw [charAt_le_iff]
    refine ⟨(fun U : Set X => Subtype.val ⁻¹' U) '' B x.1, ?_,
      (Cardinal.mk_image_le).trans (hB x.1)⟩
    obtain ⟨hBn, hBb⟩ := hBase x.1
    refine ⟨?_, ?_⟩
    · rintro _ ⟨U, hU, rfl⟩
      exact ⟨(hBn U hU).1.preimage continuous_subtype_val, (hBn U hU).2⟩
    · rintro V ⟨hVo, hxV⟩
      obtain ⟨V', hV'o, rfl⟩ := isOpen_induced_iff.1 hVo
      obtain ⟨U, hU, hxU, hUV⟩ := hBb V' ⟨hV'o, hxV⟩
      exact ⟨_, ⟨U, hU, rfl⟩, hxU, Set.preimage_mono hUV⟩
  have hA : Dense (Subtype.val ⁻¹' D : Set (↥(closure D))) := by
    intro y
    rw [closure_subtype, Subtype.image_preimage_coe, Set.inter_eq_right.2 subset_closure]
    exact y.2
  have hdens : density (↥(closure D)) ≤ 2 ^ m :=
    (density_le_mk hA).trans
      ((Cardinal.mk_preimage_of_injective _ _ Subtype.val_injective).trans hD)
  have hpos : (2 : Cardinal.{u}) ^ m ≠ 0 :=
    (Cardinal.power_pos m (zero_lt_two : (0 : Cardinal.{u}) < 2)).ne'
  calc Cardinal.mk (↥(closure D)) ≤ density (↥(closure D)) ^ character (↥(closure D)) :=
        card_le_density_pow_character_of_t2Space _
    _ ≤ (2 ^ m) ^ character (↥(closure D)) := Cardinal.power_le_power_right hdens
    _ ≤ (2 ^ m) ^ m := Cardinal.power_le_power_left hpos hchar
    _ = 2 ^ m := by rw [← Cardinal.power_mul, Cardinal.mul_eq_self hm]

/-- One step of the transfinite construction: the closure of the previous stages together with
the chosen points. -/
private noncomputable def stepF {X : Type u} [TopologicalSpace X] {W : Type u} [LinearOrder W]
    (B : X → Set (Set X)) (pt : Set (Set X) → X) (i : W) (g : ∀ j, j < i → Set X) : Set X :=
  closure (dset B pt (⋃ j : {j : W // j < i}, g j.1 j.2))

private noncomputable def chainF {X : Type u} [TopologicalSpace X] {W : Type u} [LinearOrder W]
    [WellFoundedLT W] (B : X → Set (Set X)) (pt : Set (Set X) → X) : W → Set X :=
  fun i => WellFounded.fix (C := fun _ => Set X) wellFounded_lt (stepF B pt) i

private theorem chainF_eq {X : Type u} [TopologicalSpace X] {W : Type u} [LinearOrder W]
    [WellFoundedLT W] (B : X → Set (Set X)) (pt : Set (Set X) → X) (i : W) :
    chainF B pt i = closure (dset B pt (⋃ j : {j : W // j < i}, chainF B pt j.1)) := by
  unfold chainF
  rw [WellFounded.fix_eq]
  rfl

private theorem subset_chainF_of_le {X : Type u} [TopologicalSpace X] {W : Type u}
    [LinearOrder W] [WellFoundedLT W] {B : X → Set (Set X)} {pt : Set (Set X) → X} {i j : W}
    (h : j ≤ i) : chainF B pt j ⊆ chainF B pt i := by
  rcases h.lt_or_eq with hlt | rfl
  · rw [chainF_eq B pt i]
    have h1 : chainF B pt j ⊆ ⋃ k : {k : W // k < i}, chainF B pt k.1 :=
      subset_iUnion_of_subset (⟨j, hlt⟩ : {k : W // k < i}) subset_rfl
    exact h1.trans ((subset_dset B pt _).trans subset_closure)
  · exact subset_rfl

private theorem chainF_closed {X : Type u} [TopologicalSpace X] {W : Type u} [LinearOrder W]
    [WellFoundedLT W] (B : X → Set (Set X)) (pt : Set (Set X) → X) (i : W) :
    IsClosed (chainF B pt i) := by
  rw [chainF_eq B pt i]
  exact isClosed_closure

private theorem card_chainF_le {X : Type u} [TopologicalSpace X] [T2Space X] {W : Type u}
    [LinearOrder W] [WellFoundedLT W] {B : X → Set (Set X)} {pt : Set (Set X) → X}
    {m : Cardinal.{u}} (hm : Cardinal.aleph0 ≤ m) (hBase : ∀ x, IsBaseAt x (B x))
    (hB : ∀ x, Cardinal.mk (B x) ≤ m) (hW : ∀ i : W, Cardinal.mk {j : W // j < i} ≤ m)
    (i : W) : Cardinal.mk (chainF B pt i) ≤ 2 ^ m := by
  induction i using WellFoundedLT.induction with
  | ind i ih =>
    rw [chainF_eq B pt i]
    have hκ : Cardinal.aleph0 ≤ 2 ^ m := hm.trans (Cardinal.cantor m).le
    have hU : Cardinal.mk (⋃ j : {j : W // j < i}, chainF B pt j.1) ≤ 2 ^ m :=
      card_iUnion_le_of_le _ hκ ((hW i).trans (Cardinal.cantor m).le)
        (fun j => ih j.1 j.2)
    exact card_closure_le hm hBase hB (card_dset_le hm hB hU)

/-- The initial segment below a point of a well-order of type `(succ m).ord` has size at most
`m`. -/
private theorem card_lt_le {W : Type u} [LinearOrder W] [WellFoundedLT W] {m : Cardinal.{u}}
    (hW : Ordinal.type (α := W) (· < ·) = (Order.succ m).ord) (i : W) :
    Cardinal.mk {j : W // j < i} ≤ m := by
  have h1 : Ordinal.typein (α := W) (· < ·) i < (Order.succ m).ord := by
    rw [← hW]
    exact Ordinal.typein_lt_type _ i
  have h2 : (Ordinal.typein (α := W) (· < ·) i).card < Order.succ m :=
    Cardinal.lt_ord.1 h1
  calc Cardinal.mk {j : W // j < i} = (Ordinal.typein (α := W) (· < ·) i).card :=
        (Ordinal.card_typein i).symm
    _ ≤ m := Order.lt_succ_iff.1 h2

/-- A family of fewer than `succ m` indices in a well-order of type `(succ m).ord` is bounded
strictly. -/
private theorem exists_gt_of_card_lt {W : Type u} [LinearOrder W] [WellFoundedLT W]
    {m : Cardinal.{u}} (hm : Cardinal.aleph0 ≤ m)
    (hW : Ordinal.type (α := W) (· < ·) = (Order.succ m).ord) {ι : Type u} (i : ι → W)
    (hι : Cardinal.mk ι < Order.succ m) : ∃ γ : W, ∀ a, i a < γ := by
  have hreg : (Order.succ m).ord.cof = Order.succ m :=
    (Cardinal.isRegular_succ hm).cof_ord
  have hlt : ∀ a, Ordinal.typein (α := W) (· < ·) (i a) < (Order.succ m).ord := by
    intro a
    rw [← hW]
    exact Ordinal.typein_lt_type _ (i a)
  have hs : ⨆ a, Ordinal.typein (α := W) (· < ·) (i a) + 1 < (Order.succ m).ord :=
    Ordinal.iSup_add_one_lt_of_lt_cof (by rw [hreg]; exact hι) hlt
  have hs' : ⨆ a, Ordinal.typein (α := W) (· < ·) (i a) + 1 <
      Ordinal.type (α := W) (· < ·) := by
    rw [hW]; exact hs
  refine ⟨Ordinal.enum (α := W) (· < ·) ⟨_, hs'⟩, fun a => ?_⟩
  apply (Ordinal.typein_lt_typein (α := W) (· < ·)).1
  rw [Ordinal.typein_enum]
  have hb : BddAbove (Set.range fun b => Ordinal.typein (α := W) (· < ·) (i b) + 1) :=
    Ordinal.bddAbove_of_small
  exact (lt_add_one _).trans_le (le_ciSup hb a)

/-- A set of at most `m` points lying in the union of the chain lies in a single stage. -/
private theorem small_subset_chain {X : Type u} [TopologicalSpace X] {W : Type u}
    [LinearOrder W] [WellFoundedLT W] {B : X → Set (Set X)} {pt : Set (Set X) → X}
    {m : Cardinal.{u}} (hm : Cardinal.aleph0 ≤ m)
    (hW : Ordinal.type (α := W) (· < ·) = (Order.succ m).ord)
    {A : Set X} (hA : Cardinal.mk A ≤ m) (hAE : A ⊆ ⋃ i : W, chainF B pt i) :
    ∃ γ : W, A ⊆ chainF B pt γ := by
  have hi : ∀ a : A, ∃ i : W, a.1 ∈ chainF B pt i := fun a => mem_iUnion.1 (hAE a.2)
  choose i hi using hi
  obtain ⟨γ, hγ⟩ := exists_gt_of_card_lt hm hW i (hA.trans_lt (Order.lt_succ m))
  exact ⟨γ, fun a ha => subset_chainF_of_le (hγ ⟨a, ha⟩).le (hi ⟨a, ha⟩)⟩

private theorem aleph0_le_character_of_infinite (X : Type u) [TopologicalSpace X] [T2Space X]
    [CompactSpace X] [Infinite X] : Cardinal.aleph0 ≤ character X := by
  by_contra hlt
  rw [not_le] at hlt
  have hfin : ∀ x : X, ∃ B : Set (Set X), IsBaseAt x B ∧ B.Finite := by
    intro x
    obtain ⟨B, hB, hc⟩ := exists_isBaseAt_mk_eq_charAt x
    refine ⟨B, hB, ?_⟩
    exact Cardinal.lt_aleph0_iff_set_finite.1
      (hc ▸ lt_of_le_of_lt (charAt_le_character x) hlt)
  have hsing : ∀ x : X, IsOpen ({x} : Set X) := by
    intro x
    obtain ⟨B, hB, hBf⟩ := hfin x
    have heq : ({x} : Set X) = ⋂₀ B := by
      apply Set.Subset.antisymm
      · intro z hz
        rw [mem_singleton_iff] at hz
        subst hz
        exact mem_sInter.2 fun U hU => (hB.1 U hU).2
      · intro z hz
        by_contra hzx
        obtain ⟨U0, V0, hU0, hV0, hxU0, hzV0, hdisj⟩ :=
          t2_separation (Ne.symm (fun h => hzx (mem_singleton_iff.2 h)))
        obtain ⟨U, hU, hxU, hUU0⟩ := hB.2 U0 ⟨hU0, hxU0⟩
        exact Set.disjoint_left.1 hdisj (hUU0 (mem_sInter.1 hz U hU)) hzV0
    rw [heq]
    exact hBf.isOpen_sInter fun U hU => (hB.1 U hU).1
  have hdisc : DiscreteTopology X := ⟨eq_bot_of_singletons_open hsing⟩
  exact Infinite.not_finite (finite_of_compact_of_discrete (X := X))

private theorem exists_pt (X : Type u) [Nonempty X] :
    ∃ pt : Set (Set X) → X, ∀ 𝒰 : Set (Set X), 𝒰.Finite → ⋃₀ 𝒰 ≠ univ → pt 𝒰 ∉ ⋃₀ 𝒰 := by
  have h : ∀ 𝒰 : Set (Set X), ∃ p : X, 𝒰.Finite → ⋃₀ 𝒰 ≠ univ → p ∉ ⋃₀ 𝒰 := by
    intro 𝒰
    by_cases hne : ⋃₀ 𝒰 ≠ univ
    · obtain ⟨p, hp⟩ := (ne_univ_iff_exists_notMem _).1 hne
      exact ⟨p, fun _ _ => hp⟩
    · exact ⟨Classical.arbitrary X, fun _ h' => (h' (not_not.1 hne)).elim⟩
  choose pt hpt using h
  exact ⟨pt, hpt⟩

/-- Engelking 3.1.29. For an infinite compact space `X`, the cardinality of `X` is at most
`exp χ(X)`, where `exp κ = 2 ^ κ` and `χ(X)` is the character of `X`. -/
theorem card_le_exp_character_of_isCompactSpace {X : Type u} [TopologicalSpace X]
    (hX : IsCompactSpace X) [Infinite X] :
    Cardinal.mk X ≤ (2 : Cardinal.{u}) ^ character X := by
  obtain ⟨hT2, hcpt⟩ := hX
  have : T2Space X := hT2
  have : CompactSpace X := hcpt
  have hm0 : Cardinal.aleph0 ≤ character X := aleph0_le_character_of_infinite X
  set m := character X with hmdef
  choose B hBase hBc using fun x : X => charAt_le_iff.1 (charAt_le_character x)
  obtain ⟨pt, hpt⟩ := exists_pt X
  obtain ⟨W, hWlo, hWwf, hWtype⟩ : ∃ (W : Type u) (_ : LinearOrder W) (_ : WellFoundedLT W),
      Ordinal.type (α := W) (· < ·) = (Order.succ m).ord :=
    ⟨(Order.succ m).ord.ToType, inferInstance, inferInstance, Ordinal.type_toType _⟩
  have hWc : Cardinal.mk W = Order.succ m := by
    rw [← Ordinal.card_type (α := W) (· < ·), hWtype, Cardinal.card_ord]
  have hκ : Cardinal.aleph0 ≤ 2 ^ m := hm0.trans (Cardinal.cantor m).le
  have hWle : Cardinal.mk W ≤ 2 ^ m := by
    rw [hWc]
    exact Order.succ_le_of_lt (Cardinal.cantor m)
  have hchain : ∀ i : W, Cardinal.mk (chainF B pt i) ≤ 2 ^ m :=
    fun i => card_chainF_le hm0 hBase hBc (fun j => card_lt_le hWtype j) i
  obtain ⟨E, hE⟩ : ∃ E : Set X, E = ⋃ i : W, chainF B pt i := ⟨_, rfl⟩
  have hEcard : Cardinal.mk E ≤ 2 ^ m := by
    rw [hE]
    exact card_iUnion_le_of_le _ hκ hWle hchain
  -- `E` is closed: a point of the closure is the limit of a set of at most `m` points of `E`.
  have hEcl : ∀ x, x ∈ closure E → x ∈ E := by
    intro x hx
    have hex : ∀ U ∈ B x, ∃ a, a ∈ U ∧ a ∈ E := by
      intro U hU
      obtain ⟨a, haU, haE⟩ :=
        mem_closure_iff.1 hx U ((hBase x).1 U hU).1 ((hBase x).1 U hU).2
      exact ⟨a, haU, haE⟩
    choose! a haU haE using hex
    have hsub : a '' B x ⊆ ⋃ i : W, chainF B pt i := by
      rw [← hE]
      rintro _ ⟨U, hU, rfl⟩
      exact haE U hU
    have hcardA : Cardinal.mk (a '' B x) ≤ m := Cardinal.mk_image_le.trans (hBc x)
    have hxcl : x ∈ closure (a '' B x) := by
      rw [mem_closure_iff]
      intro V hVo hxV
      obtain ⟨U, hU, -, hUV⟩ := (hBase x).2 V ⟨hVo, hxV⟩
      exact ⟨a U, hUV (haU U hU), ⟨U, hU, rfl⟩⟩
    obtain ⟨γ, hγ⟩ := small_subset_chain hm0 hWtype hcardA hsub
    have hsubγ : closure (a '' B x) ⊆ chainF B pt γ := closure_minimal hγ (chainF_closed B pt γ)
    rw [hE]
    exact mem_iUnion.2 ⟨γ, hsubγ hxcl⟩
  have hEclosed : IsClosed E := isClosed_of_closure_subset (fun x hx => hEcl x hx)
  have hEcpt : IsCompact E := hEclosed.isCompact
  -- `E = X`: otherwise a point `y ∉ E` is separated from every point of `E` by a base element,
  -- and compactness of `E` gives a finite family contradicting the choice function `pt`.
  have hEuniv : E = univ := by
    by_contra hne
    obtain ⟨y, hy⟩ := (ne_univ_iff_exists_notMem _).1 hne
    have hsep : ∀ x ∈ E, ∃ U ∈ B x, y ∉ U := by
      intro x hxE
      have hxy : x ≠ y := fun h => hy (h ▸ hxE)
      obtain ⟨U0, V0, hU0, hV0, hxU0, hyV0, hdisj⟩ := t2_separation hxy
      obtain ⟨U, hU, -, hUU0⟩ := (hBase x).2 U0 ⟨hU0, hxU0⟩
      exact ⟨U, hU, fun hyU => Set.disjoint_left.1 hdisj (hUU0 hyU) hyV0⟩
    choose! U hUB hUy using hsep
    have hUo : ∀ x : E, IsOpen (U x.1) := fun x => ((hBase x.1).1 (U x.1) (hUB x.1 x.2)).1
    have hcov : E ⊆ ⋃ x : E, U x.1 := fun x hx =>
      mem_iUnion.2 ⟨⟨x, hx⟩, ((hBase x).1 (U x) (hUB x hx)).2⟩
    obtain ⟨t, ht⟩ := hEcpt.elim_finite_subcover (fun x : E => U x.1) hUo hcov
    set 𝒰 : Set (Set X) := (fun x : E => U x.1) '' (t : Set E) with h𝒰
    have h𝒰fin : 𝒰.Finite := (Finset.finite_toSet t).image _
    have hy𝒰 : y ∉ ⋃₀ 𝒰 := by
      rintro ⟨V, ⟨x, -, rfl⟩, hyV⟩
      exact hUy x.1 x.2 hyV
    have h𝒰ne : ⋃₀ 𝒰 ≠ univ := fun h => hy𝒰 (h ▸ mem_univ y)
    have hidx : ∀ x : E, ∃ i : W, x.1 ∈ chainF B pt i := fun x => by
      have hx : x.1 ∈ ⋃ i : W, chainF B pt i := by
        rw [← hE]
        exact x.2
      exact mem_iUnion.1 hx
    choose idx hidx using hidx
    have hfinι : Cardinal.mk (t : Set E) < Order.succ m :=
      (Cardinal.lt_aleph0_iff_set_finite.2 (Finset.finite_toSet t)).trans_le
        (hm0.trans (Order.le_succ m))
    obtain ⟨γ, hγ⟩ := exists_gt_of_card_lt hm0 hWtype (fun x : (t : Set E) => idx x.1) hfinι
    have hpoint : ∀ x : E, x ∈ t → x.1 ∈ ⋃ j : {j : W // j < γ}, chainF B pt j.1 := by
      intro x hx
      exact mem_iUnion.2 ⟨⟨idx x, hγ ⟨x, hx⟩⟩, hidx x⟩
    have h𝒰sub : 𝒰 ⊆ Bs B (⋃ j : {j : W // j < γ}, chainF B pt j.1) := by
      rintro _ ⟨x, hx, rfl⟩
      exact mem_iUnion.2 ⟨⟨x.1, hpoint x hx⟩, hUB x.1 x.2⟩
    have hchoose : pt 𝒰 ∈ chooseSet B pt (⋃ j : {j : W // j < γ}, chainF B pt j.1) :=
      ⟨𝒰, ⟨h𝒰sub, h𝒰fin, h𝒰ne⟩, rfl⟩
    have hEγ : pt 𝒰 ∈ chainF B pt γ := by
      rw [chainF_eq B pt γ]
      exact subset_closure (Or.inr hchoose)
    have hEmem : pt 𝒰 ∈ E := by
      rw [hE]
      exact mem_iUnion.2 ⟨γ, hEγ⟩
    obtain ⟨i, hi, hmem⟩ := mem_iUnion₂.1 (ht hEmem)
    exact hpt 𝒰 h𝒰fin h𝒰ne ⟨U i.1, ⟨i, hi, rfl⟩, hmem⟩
  rw [hEuniv, Cardinal.mk_univ] at hEcard
  exact hEcard

end Engelking
