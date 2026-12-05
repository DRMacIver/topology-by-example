import Engelking.Glossary.Ch2

open Set Topology

namespace Engelking

universe u

/-! Helpers. A one-point space with the discrete topology, used as the summands in the
counterexamples; and the cardinal bound for a sum over an index set of size `≤ m`. -/

/-- A one-point space, with the discrete topology. -/
private abbrev Pt : Type u := PUnit.{u + 1}

private instance instTopologicalSpacePt : TopologicalSpace Pt := ⊤

/-- The image of an open set of a summand under the inclusion of that summand is open. -/
private theorem isOpen_image_sigmaMk {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] (s : S) {U : Set (X s)} (hU : IsOpen U) :
    IsOpen (Sigma.mk s '' U : Set (Σ s, X s)) :=
  (isOpenMap_sigmaMk (i := s)) U hU

private theorem isOpen_singleton_sigma_pt {S : Type u} (p : Σ _ : S, Pt) :
    IsOpen ({p} : Set (Σ _ : S, Pt)) :=
  isOpen_sigma_iff.2 fun _ => isOpen_discrete _

/-- The cardinality of a sum of families of size `≤ m` is `≤ m`, when `m` is infinite and the
index set has size `≤ m`. -/
private theorem mk_sigma_le_of_forall {S : Type u} {ι : S → Type u} {m : Cardinal.{u}}
    (hS : Cardinal.mk S ≤ m) (hm : Cardinal.aleph0 ≤ m) (h : ∀ s, Cardinal.mk (ι s) ≤ m) :
    Cardinal.mk (Σ s, ι s) ≤ m := by
  rw [Cardinal.mk_sigma]
  calc Cardinal.sum (fun s => Cardinal.mk (ι s))
      ≤ Cardinal.sum (fun _ : S => m) := Cardinal.sum_le_sum _ _ h
    _ = Cardinal.mk S * m := by rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id]
    _ ≤ max (max (Cardinal.mk S) m) Cardinal.aleph0 := Cardinal.mul_le_max _ _
    _ ≤ m := max_le (max_le hS le_rfl) hm

/-- If every point of `X` is open, then the cardinality of `X` is at most its weight. -/
private theorem mk_le_weight_of_singletons_open {X : Type u} [TopologicalSpace X]
    (hX : ∀ x : X, IsOpen ({x} : Set X)) : Cardinal.mk X ≤ weight X := by
  obtain ⟨B, hB, hBw⟩ := exists_isBase_mk_eq_weight (X := X)
  have key : ∀ x : X, ∃ U ∈ B, x ∈ U ∧ U ⊆ {x} := fun x =>
    (isBase_iff_forall_isNbhd.1 hB).2 x {x} ⟨hX x, mem_singleton x⟩
  choose U hUB hxU hUsub using key
  have hinj : Function.Injective (fun x => (⟨U x, hUB x⟩ : ↥B)) := by
    intro x y e
    have hUeq : U x = U y := congrArg Subtype.val e
    have hxy : x ∈ U y := by
      rw [← hUeq]
      exact hxU x
    exact mem_singleton_iff.1 (hUsub y hxy)
  exact (Cardinal.mk_le_of_injective hinj).trans hBw.le

/-- A one-point space has weight and density at most `m` whenever `m` is infinite. -/
private theorem weight_pt_le {m : Cardinal.{u}} (hm : Cardinal.aleph0 ≤ m) :
    weight Pt ≤ m := by
  refine weight_le_iff.2 ⟨{univ}, isBase_iff_forall_isNbhd.2 ⟨?_, ?_⟩, ?_⟩
  · intro U hU
    rw [mem_singleton_iff.1 hU]
    exact isOpen_univ
  · intro x V hV
    refine ⟨univ, mem_singleton _, mem_univ x, fun y _ => ?_⟩
    rw [Subsingleton.elim y x]
    exact hV.2
  · rw [Cardinal.mk_singleton]
    exact Cardinal.one_le_aleph0.trans hm

private theorem density_pt_le {m : Cardinal.{u}} (hm : Cardinal.aleph0 ≤ m) :
    density Pt ≤ m := by
  refine density_le_iff.2 ⟨univ, dense_univ, ?_⟩
  exact (Cardinal.mk_le_one_iff_set_subsingleton.2 subsingleton_univ).trans
    (Cardinal.one_le_aleph0.trans hm)

/-- Engelking 2.2.D.weight-density-character. For every infinite cardinal `m`, the property
"weight is at most `m`" is `m`-additive: a sum of at most `m` spaces, each of weight at most `m`,
has weight at most `m`. -/
theorem isMAdditive_weight_le (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) :
    IsMAdditive m (fun (X : Type u) [TopologicalSpace X] => weight X ≤ m) := by
  intro S X _ hS hX
  have hX' : ∀ s, weight (X s) ≤ m := hX
  choose B hB hBm using fun s => weight_le_iff.1 (hX' s)
  have hBo : ∀ s, ∀ U ∈ B s, IsOpen U := fun s => (isBase_iff_forall_isNbhd.1 (hB s)).1
  have hBn : ∀ s, ∀ (x : X s) (V : Set (X s)), IsOpen V → x ∈ V →
      ∃ U ∈ B s, x ∈ U ∧ U ⊆ V := fun s x V hV hxV =>
    (isBase_iff_forall_isNbhd.1 (hB s)).2 x V ⟨hV, hxV⟩
  -- the family of images of members of the bases of the summands
  let W : Set (Set (Σ s, X s)) :=
    Set.range fun p : (Σ s, ↥(B s)) => Sigma.mk p.1 '' (p.2 : Set (X p.1))
  have hWbase : IsBase W := by
    rw [isBase_iff_forall_isNbhd]
    refine ⟨?_, ?_⟩
    · rintro V ⟨⟨s, U⟩, rfl⟩
      exact isOpen_image_sigmaMk s (hBo s (U : Set (X s)) U.2)
    · rintro ⟨s, a⟩ V ⟨hVo, hVa⟩
      have hpre : IsOpen (Sigma.mk s ⁻¹' V : Set (X s)) :=
        hVo.preimage (continuous_sigmaMk (i := s))
      obtain ⟨U, hU, haU, hUV⟩ := hBn s a _ hpre hVa
      refine ⟨Sigma.mk s '' U, ⟨⟨s, ⟨U, hU⟩⟩, rfl⟩, ⟨a, haU, rfl⟩, ?_⟩
      rintro _ ⟨b, hb, rfl⟩
      exact hUV hb
  refine weight_le_iff.2 ⟨W, hWbase, ?_⟩
  exact (Cardinal.mk_range_le).trans (mk_sigma_le_of_forall hS hm hBm)

/-- Engelking 2.2.D.weight-density-character. For every infinite cardinal `m`, the property
"weight is at most `m`" is not additive: there are sums of arbitrarily many one-point spaces
whose weight exceeds `m`. -/
theorem not_isAdditive_weight_le (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) :
    ¬ IsAdditive (fun (X : Type u) [TopologicalSpace X] => weight X ≤ m) := by
  intro h
  have hlt : m < Cardinal.mk (Set m.out) := by
    rw [Cardinal.mk_set, Cardinal.mk_out]
    exact Cardinal.cantor m
  have hw : ∀ _ : Set m.out, weight Pt ≤ m := fun _ => weight_pt_le hm
  have hsum : weight (Σ _ : Set m.out, Pt) ≤ m := h (Set m.out) (fun _ => Pt) hw
  have hinj : Function.Injective (fun s : Set m.out => (⟨s, PUnit.unit⟩ : Σ _ : Set m.out, Pt)) :=
    fun _ _ e => congrArg Sigma.fst e
  have hle : Cardinal.mk (Set m.out) ≤ m :=
    ((Cardinal.mk_le_of_injective hinj).trans
      (mk_le_weight_of_singletons_open fun p => isOpen_singleton_sigma_pt p)).trans hsum
  exact absurd hle (not_le.2 hlt)

/-- Engelking 2.2.D.weight-density-character. For every infinite cardinal `m`, the property
"density is at most `m`" is `m`-additive: a sum of at most `m` spaces, each of density at most `m`,
has density at most `m`. -/
theorem isMAdditive_density_le (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) :
    IsMAdditive m (fun (X : Type u) [TopologicalSpace X] => density X ≤ m) := by
  intro S X _ hS hX
  have hX' : ∀ s, density (X s) ≤ m := hX
  choose D hD hDm using fun s => density_le_iff.1 (hX' s)
  have hdense : Dense (Set.range fun p : (Σ s, ↥(D s)) => (⟨p.1, p.2.1⟩ : Σ s, X s)) := by
    refine dense_iff_inter_open.2 fun U hU ⟨⟨s, a⟩, ha⟩ => ?_
    have hpre : IsOpen (Sigma.mk s ⁻¹' U : Set (X s)) :=
      hU.preimage (continuous_sigmaMk (i := s))
    obtain ⟨d, hdD, hdU⟩ := (hD s).exists_mem_open hpre ⟨a, ha⟩
    exact ⟨⟨s, d⟩, hdU, ⟨⟨s, ⟨d, hdD⟩⟩, rfl⟩⟩
  refine density_le_iff.2 ⟨_, hdense, ?_⟩
  exact (Cardinal.mk_range_le).trans (mk_sigma_le_of_forall hS hm hDm)

/-- Engelking 2.2.D.weight-density-character. For every infinite cardinal `m`, the property
"density is at most `m`" is not additive: there are sums of arbitrarily many one-point spaces
whose density exceeds `m`. -/
theorem not_isAdditive_density_le (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) :
    ¬ IsAdditive (fun (X : Type u) [TopologicalSpace X] => density X ≤ m) := by
  intro h
  have hlt : m < Cardinal.mk (Set m.out) := by
    rw [Cardinal.mk_set, Cardinal.mk_out]
    exact Cardinal.cantor m
  have hw : ∀ _ : Set m.out, density Pt ≤ m := fun _ => density_pt_le hm
  have hsum : density (Σ _ : Set m.out, Pt) ≤ m := h (Set m.out) (fun _ => Pt) hw
  obtain ⟨D, hD, hDm⟩ := density_le_iff.1 hsum
  have hall : ∀ p : (Σ _ : Set m.out, Pt), p ∈ D := fun p => by
    obtain ⟨x, hxD, hxp⟩ := hD.exists_mem_open (isOpen_singleton_sigma_pt p)
      (singleton_nonempty p)
    rw [mem_singleton_iff.1 hxp] at hxD
    exact hxD
  have hinj : Function.Injective (fun p : (Σ _ : Set m.out, Pt) => (⟨p, hall p⟩ : ↥D)) :=
    fun _ _ e => congrArg (fun q : ↥D => q.1) e
  have hinj' : Function.Injective (fun s : Set m.out => (⟨s, PUnit.unit⟩ : Σ _ : Set m.out, Pt)) :=
    fun _ _ e => congrArg Sigma.fst e
  have hle : Cardinal.mk (Set m.out) ≤ m :=
    ((Cardinal.mk_le_of_injective hinj').trans (Cardinal.mk_le_of_injective hinj)).trans hDm
  exact absurd hle (not_le.2 hlt)

/-- Engelking 2.2.D.weight-density-character. For every cardinal `m`, the property
"character is at most `m`" is additive: a sum of spaces each of character at most `m` has
character at most `m`. -/
theorem isAdditive_character_le (m : Cardinal.{u}) :
    IsAdditive (fun (X : Type u) [TopologicalSpace X] => character X ≤ m) := by
  intro S X _ hX
  have hX' : ∀ s, character (X s) ≤ m := hX
  refine character_le_iff.2 fun p => ?_
  obtain ⟨s, a⟩ := p
  obtain ⟨C, hC, hCm⟩ := charAt_le_iff.1 ((charAt_le_character a).trans (hX' s))
  refine charAt_le_iff.2 ⟨(fun U : Set (X s) => (Sigma.mk s : X s → Σ s, X s) '' U) '' C,
    ⟨?_, ?_⟩, (Cardinal.mk_image_le).trans hCm⟩
  · rintro _ ⟨U, hU, rfl⟩
    exact ⟨isOpen_image_sigmaMk s (hC.1 U hU).1, ⟨a, (hC.1 U hU).2, rfl⟩⟩
  · intro V hV
    obtain ⟨U, hU, haU, hUV⟩ := hC.2 (Sigma.mk s ⁻¹' V)
      ⟨hV.1.preimage (continuous_sigmaMk (i := s)), hV.2⟩
    refine ⟨Sigma.mk s '' U, ⟨U, hU, rfl⟩, ⟨a, haU, rfl⟩, ?_⟩
    rintro _ ⟨b, hb, rfl⟩
    exact hUV hb

end Engelking
