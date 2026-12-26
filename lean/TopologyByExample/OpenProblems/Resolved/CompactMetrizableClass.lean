/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
import TopologyByExample.Theorems.SparseTwin007

/-!
# Abelian groups that are not built from compact and metrizable groups

Let `𝒞ℳ` be the smallest class of Hausdorff abelian topological groups that contains the compact
and the metrizable groups and is closed under extensions, quotients and closed subgroups, and let
`𝒞𝒮ℳ` be defined in the same way from the compact and the second-countable groups.

Every group in these classes has a sequence of neighbourhoods `U n` of the identity such that each
neighbourhood `V` of the identity has finitely many translates that cover some `U n`. A countable
dense subgroup of the power of the integers with the set of binary sequences as exponent has no
such sequence. It is countable, so it is cosmic and `ω`-narrow. This answers TBE-OP-2356,
TBE-OP-3249 and TBE-OP-3561, which come from *Topological Groups and Related Structures* by
Arhangel'skii and Tkachenko.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.CompactMetrizableClass

/-- There are countably many neighbourhoods of `1` such that every neighbourhood of `1` has
finitely many translates covering one of them. -/
private def Star (G : Type) [CommGroup G] [TopologicalSpace G] : Prop :=
  ∃ U : ℕ → Set G, (∀ n, U n ∈ 𝓝 1) ∧
    ∀ V ∈ 𝓝 (1 : G), ∃ n, ∃ F : Set G, F.Finite ∧ ∀ x ∈ U n, ∃ f ∈ F, f⁻¹ * x ∈ V

private theorem star_of_compact (G : Type) [CommGroup G] [TopologicalSpace G]
    [IsTopologicalGroup G] [CompactSpace G] : Star G := by
  refine ⟨fun _ ↦ univ, fun _ ↦ univ_mem, fun V hV ↦ ⟨0, ?_⟩⟩
  obtain ⟨F, -, hF⟩ := isCompact_univ.elim_nhds_subcover (fun g : G ↦ (fun x ↦ g⁻¹ * x) ⁻¹' V)
    fun g _ ↦ (continuous_const.mul continuous_id).continuousAt.preimage_mem_nhds
      (by simpa using hV)
  refine ⟨F, F.finite_toSet, fun x hx ↦ ?_⟩
  obtain ⟨f, hf, h⟩ := mem_iUnion₂.1 (hF hx)
  exact ⟨f, hf, h⟩

private theorem star_of_firstCountable (G : Type) [CommGroup G] [TopologicalSpace G]
    [FirstCountableTopology G] : Star G := by
  obtain ⟨U, hU⟩ := (𝓝 (1 : G)).exists_antitone_basis
  refine ⟨U, fun n ↦ hU.mem n, fun V hV ↦ ?_⟩
  obtain ⟨n, hn⟩ := hU.mem_iff.1 hV
  exact ⟨n, {1}, finite_singleton 1, fun x hx ↦ ⟨1, rfl, by simpa using hn hx⟩⟩

private theorem star_quotient {K Q : Type} [CommGroup K] [CommGroup Q] [TopologicalSpace K]
    [TopologicalSpace Q] {q : K →* Q} (hc : Continuous q) (ho : IsOpenMap q) (h : Star K) :
    Star Q := by
  obtain ⟨U, hU, h⟩ := h
  refine ⟨fun n ↦ q '' U n, fun n ↦ ?_, fun V hV ↦ ?_⟩
  · simpa using ho.image_mem_nhds (hU n)
  · obtain ⟨n, F, hF, h⟩ := h (q ⁻¹' V) (hc.continuousAt.preimage_mem_nhds (by simpa using hV))
    refine ⟨n, q '' F, hF.image q, ?_⟩
    rintro _ ⟨x, hx, rfl⟩
    obtain ⟨f, hf, h⟩ := h x hx
    exact ⟨q f, mem_image_of_mem q hf, by simpa using h⟩

private theorem star_subgroup {K : Type} [CommGroup K] [TopologicalSpace K] [IsTopologicalGroup K]
    (H : Subgroup K) (h : Star K) : Star H := by
  obtain ⟨U, hU, h⟩ := h
  refine ⟨fun n ↦ Subtype.val ⁻¹' U n,
    fun n ↦ continuous_subtypeVal.continuousAt.preimage_mem_nhds (hU n), fun V hV ↦ ?_⟩
  obtain ⟨V', hV', hVV⟩ := mem_nhds_subtype _ _ _ |>.1 hV
  have hd : Tendsto (fun p : K × K ↦ p.1⁻¹ * p.2) (𝓝 1 ×ˢ 𝓝 1) (𝓝 1) := by
    have : Continuous fun p : K × K ↦ p.1⁻¹ * p.2 := by fun_prop
    simpa [nhds_prod_eq] using this.tendsto (1, 1)
  obtain ⟨V₁, hV₁, hd⟩ := mem_prod_same_iff.1 (hd hV')
  obtain ⟨n, F, hF, h⟩ := h V₁ hV₁
  have hc : ∀ f : K, (∃ y : H, f⁻¹ * y.val ∈ V₁) → ∃ y : H, f⁻¹ * y.val ∈ V₁ := fun _ h ↦ h
  choose! c hc using hc
  refine ⟨n, c '' F, hF.image c, fun x hx ↦ ?_⟩
  obtain ⟨f, hf, h⟩ := h x.val hx
  refine ⟨c f, mem_image_of_mem c hf, hVV ?_⟩
  have := hd (mk_mem_prod (hc f ⟨x, h⟩) h)
  rw [mem_preimage] at this ⊢
  convert this using 1
  change (c f).val⁻¹ * x.val = _
  dsimp only
  group

private theorem exists_symm {K : Type} [CommGroup K] [TopologicalSpace K] [IsTopologicalGroup K]
    {W : Set K} (hW : W ∈ 𝓝 1) : ∃ S ∈ 𝓝 (1 : K),
      ∀ a ∈ S, ∀ b ∈ S, ∀ c ∈ S, ∀ d ∈ S, a * b⁻¹ * c⁻¹ * d ∈ W ∧ a * b * c⁻¹ ∈ W := by
  obtain ⟨S₁, h₁, h⟩ : ∃ S ∈ 𝓝 (1 : K), ∀ p ∈ (S ×ˢ S) ×ˢ (S ×ˢ S),
      p.1.1 * p.1.2⁻¹ * p.2.1⁻¹ * p.2.2 ∈ W := by
    have hc : Continuous fun p : (K × K) × K × K ↦ p.1.1 * p.1.2⁻¹ * p.2.1⁻¹ * p.2.2 := by
      fun_prop
    have h1 := hc.tendsto ((1, 1), 1, 1)
    simp only [inv_one, mul_one, nhds_prod_eq] at h1
    obtain ⟨S, hS, h⟩ := mem_prod_same_iff.1 (h1 hW)
    obtain ⟨A, hA, B, hB, hAB⟩ := mem_prod_iff.1 hS
    refine ⟨A ∩ B, inter_mem hA hB, fun p hp ↦ h ⟨hAB ⟨hp.1.1.1, hp.1.2.2⟩,
      hAB ⟨hp.2.1.1, hp.2.2.2⟩⟩⟩
  exact ⟨S₁, h₁, fun a ha b hb c hc d hd ↦ ⟨h ((a, b), c, d) ⟨⟨ha, hb⟩, hc, hd⟩, by
    simpa [mul_right_comm] using
      h ((a, 1), c, b) ⟨⟨ha, mem_of_mem_nhds h₁⟩, hc, hb⟩⟩⟩

private theorem add_eq₁ {A : Type} [AddCommGroup A] (x c f : A) :
    x + -c + -(-f + x) + (-f + c) = 0 := by abel

private theorem add_eq₂ {A : Type} [AddCommGroup A] (x c g s t : A) :
    -(c + g) + x = -g + (x + -c + -s + t) + s + -t := by abel

private theorem star_extension {E K Q : Type} [CommGroup E] [CommGroup K] [CommGroup Q]
    [TopologicalSpace E] [TopologicalSpace K] [TopologicalSpace Q] [IsTopologicalGroup K]
    {i : E →* K} {p : K →* Q} (hi : IsInducing i) (hp : Continuous p) (ho : IsOpenMap p)
    (hk : ∀ g, p g = 1 ↔ g ∈ range i) (hE : Star E) (hQ : Star Q) : Star K := by
  obtain ⟨A, hA, hE⟩ := hE
  obtain ⟨P, hP, hQ⟩ := hQ
  have h1 (n : ℕ) : ∃ W ∈ 𝓝 (1 : K), i ⁻¹' W ⊆ A n := by
    simpa [hi.nhds_eq_comap, mem_comap] using hA n
  choose W hW hWA using h1
  choose S hS hSW using fun n ↦ exists_symm (hW n)
  have hU (m : ℕ) : (⋂ k ∈ Iic m, S k ∩ p ⁻¹' P k) ∈ 𝓝 (1 : K) :=
    (biInter_mem (finite_Iic m)).2 fun k _ ↦
      inter_mem (hS k) (hp.continuousAt.preimage_mem_nhds (by simpa using hP k))
  refine ⟨fun m ↦ ⋂ k ∈ Iic m, S k ∩ p ⁻¹' P k, hU, fun V hV ↦ ?_⟩
  obtain ⟨V₁, hV₁, hVV⟩ := exists_symm hV
  obtain ⟨n, F₁, hF₁, h₁⟩ := hE (i ⁻¹' V₁)
    (hi.continuous.continuousAt.preimage_mem_nhds (by simpa using hV₁))
  have hT : S n ∩ V₁ ∈ 𝓝 (1 : K) := inter_mem (hS n) hV₁
  obtain ⟨m, F₂, hF₂, h₂⟩ := hQ (p '' (S n ∩ V₁)) (by simpa using ho.image_mem_nhds hT)
  have hc : ∀ f : Q, (∃ y ∈ S n, f⁻¹ * p y ∈ p '' (S n ∩ V₁)) →
      ∃ y ∈ S n, f⁻¹ * p y ∈ p '' (S n ∩ V₁) := fun _ h ↦ h
  choose! c hcS hc using hc
  refine ⟨max n m, image2 (fun f g ↦ c f * i g) F₂ F₁, hF₂.image2 _ hF₁, fun x hx ↦ ?_⟩
  have hxn : x ∈ S n := (mem_iInter₂.1 hx n (le_max_left n m)).1
  obtain ⟨f, hf, h⟩ := h₂ (p x) (mem_iInter₂.1 hx m (le_max_right n m)).2
  obtain ⟨t₁, ht₁, h3⟩ := h
  obtain ⟨t₂, ht₂, h4⟩ := hc f ⟨x, hxn, t₁, ht₁, h3⟩
  obtain ⟨e, he⟩ := (hk (x * (c f)⁻¹ * t₁⁻¹ * t₂)).1 (by
    rw [map_mul, map_mul, map_mul, map_inv, map_inv, h3, h4]
    exact add_eq₁ (A := Additive Q) _ _ _)
  have heA : e ∈ A n := hWA n (by
    rw [mem_preimage, he]
    exact (hSW n x hxn _ (hcS f ⟨x, hxn, t₁, ht₁, h3⟩) t₁ ht₁.1 t₂ ht₂.1).1)
  obtain ⟨g, hg, hv⟩ := h₁ e heA
  refine ⟨_, mem_image2_of_mem hf hg, ?_⟩
  have := (hVV _ hv t₁ ht₁.2 t₂ ht₂.2 t₂ ht₂.2).2
  rw [map_mul, map_inv, he] at this
  convert this using 1
  exact add_eq₂ (A := Additive K) _ _ _ _ _

private theorem star_of_mem_cm {G : Type} [CommGroup G] [TopologicalSpace G]
    (h : ArhangelskiiTkachenkoGroups2.IsInCMClass G) : Star G := by
  refine h (fun H [_] [_] ↦ Star H) ?_ ?_ ?_ ?_ ?_
  · intro H _ _ _ _ _
    exact star_of_compact H
  · intro H _ _ _ _ _
    exact star_of_firstCountable H
  · rintro E K Q _ _ _ _ _ _ _ _ _ _ _ _ hE hQ ⟨i, p, hi, hp, ho, -, hk⟩
    exact star_extension hi.isInducing hp ho hk hE hQ
  · intro K Q _ _ _ _ q _ _ _ _ hc ho _ h
    exact star_quotient hc ho h
  · intro K _ _ H _ _ _ h
    exact star_subgroup H h

private theorem star_of_mem_csm {G : Type} [CommGroup G] [TopologicalSpace G]
    (h : ArhangelskiiTkachenkoGroups2.IsInCSMClass G) : Star G := by
  refine h (fun H [_] [_] ↦ Star H) ?_ ?_ ?_ ?_ ?_
  · intro H _ _ _ _ _
    exact star_of_compact H
  · intro H _ _ _ _ _
    exact star_of_firstCountable H
  · rintro E K Q _ _ _ _ _ _ _ _ _ _ _ _ hE hQ ⟨i, p, hi, hp, ho, -, hk⟩
    exact star_extension hi.isInducing hp ho hk hE hQ
  · intro K Q _ _ _ _ q _ _ _ _ hc ho _ h
    exact star_quotient hc ho h
  · intro K _ _ H _ _ _ h
    exact star_subgroup H h

/-- The discrete group of integers, written multiplicatively. -/
private abbrev Z : Type := Multiplicative ℤ

/-- The exponent. -/
private abbrev Index : Type := ℕ → Bool

private instance : Uncountable Index := by
  rw [← Cardinal.aleph0_lt_mk_iff]
  simpa using Cardinal.cantor Cardinal.aleph0

private theorem exists_dense :
    ∃ D : Subgroup (Index → Z), Countable D ∧ Dense (D : Set (Index → Z)) := by
  have : SeparableSpace (Index → Z) :=
    Solutions.CompactAbelian.separableSpace_pi_of_injective (A := Index) (H := Z) id injective_id
  obtain ⟨s, hs, hd⟩ := exists_countable_dense (Index → Z)
  have := hs.to_subtype
  have hc : Countable (Subgroup.closure s) := by
    have : Countable (FreeGroup s) := inferInstanceAs (Countable (Quot _))
    rw [← Subtype.range_coe (s := s), ← FreeGroup.range_lift_eq_closure]
    exact (countable_range _).to_subtype
  exact ⟨Subgroup.closure s, hc, hd.mono Subgroup.subset_closure⟩

private theorem not_star {D : Subgroup (Index → Z)} (hd : Dense (D : Set (Index → Z))) :
    ¬ Star D := by
  rintro ⟨U, hU, h⟩
  have h1 (n : ℕ) : ∃ A : Finset Index, ∀ x : D, (∀ a ∈ A, x.val a = 1) → x ∈ U n := by
    obtain ⟨W, hW, hWU⟩ := (mem_nhds_subtype _ _ _).1 (hU n)
    obtain ⟨W', hW', ho, h1⟩ := mem_nhds_iff.1 hW
    obtain ⟨A, t, ht, hA⟩ := isOpen_pi_iff.1 ho 1 h1
    exact ⟨A, fun x hx ↦ hWU (hW' (hA fun a ha ↦ by rw [hx a ha]; exact (ht a ha).2))⟩
  choose A hA using h1
  obtain ⟨α, hα⟩ : ∃ α : Index, α ∉ ⋃ n, (A n : Set Index) := by
    by_contra! hc
    exact not_countable_univ (α := Index) ((countable_iUnion fun n ↦ (A n).countable_toSet).mono
      fun x _ ↦ hc x)
  have hc : Continuous fun x : D ↦ x.val α := (continuous_apply α).comp continuous_subtypeVal
  obtain ⟨n, F, hF, h⟩ := h {x | x.val α = 1}
    (((isOpen_discrete {(1 : Z)}).preimage hc).mem_nhds rfl)
  have h2 (k : Z) : k ∈ (fun x : D ↦ x.val α) '' F := by
    let O : Set (Index → Z) := {x | (∀ a ∈ A n, x a = 1) ∧ x α = k}
    have hO : IsOpen O := by
      have : O = (⋂ a ∈ A n, (fun x : Index → Z ↦ x a) ⁻¹' {1}) ∩
          (fun x : Index → Z ↦ x α) ⁻¹' {k} := by
        ext x
        simp [O]
      rw [this]
      exact (isOpen_biInter_finset fun a _ ↦
        (isOpen_discrete _).preimage (continuous_apply a)).inter
        ((isOpen_discrete _).preimage (continuous_apply α))
    classical
    obtain ⟨x, hx, hxD⟩ := hd.inter_open_nonempty O hO ⟨fun a ↦ if a = α then k else 1,
      fun a ha ↦ ite_eq_right_iff.2 fun e ↦ (hα (mem_iUnion.2 ⟨n, e ▸ ha⟩)).elim, ite_eq_left rfl⟩
    obtain ⟨f, hf, hfx⟩ := h ⟨x, hxD⟩ (hA n ⟨x, hxD⟩ hx.1)
    refine ⟨f, hf, ?_⟩
    have h3 : (f.val α)⁻¹ * x α = 1 := hfx
    rw [hx.2, inv_mul_eq_one] at h3
    exact h3
  exact infinite_univ ((hF.image _).subset fun k _ ↦ h2 k)

/-- **TBE-OP-2356** is true: there is a Hausdorff abelian group outside `𝒞ℳ`. -/
public theorem op2356 : ArhangelskiiTkachenkoGroups2.AbelianGroupOutsideCMClass := by
  obtain ⟨D, -, hd⟩ := exists_dense
  exact ⟨D, inferInstance, inferInstance, inferInstance, inferInstance,
    fun h ↦ not_star hd (star_of_mem_cm h)⟩

/-- **TBE-OP-3249** is true: there is an `ω`-narrow Hausdorff abelian group outside `𝒞𝒮ℳ`. -/
public theorem op3249 :
    ArhangelskiiTkachenkoGroups2.OmegaNarrowAbelianGroupOutsideCSMClass := by
  obtain ⟨D, hD, hd⟩ := exists_dense
  refine ⟨D, inferInstance, inferInstance,
    ⟨inferInstance, fun U _ h1 ↦ ⟨univ, countable_univ, ?_⟩⟩, inferInstance,
    fun h ↦ not_star hd (star_of_mem_csm h)⟩
  exact eq_univ_of_forall fun x ↦ mem_iUnion₂.2 ⟨x, mem_univ x, 1, h1, mul_one x⟩

/-- **TBE-OP-3561** is false: there is a cosmic Hausdorff abelian group outside `𝒞𝒮ℳ`. -/
public theorem op3561 : ¬ ArhangelskiiTkachenkoGroups2.CosmicAbelianGroupInCSMClass := by
  intro h
  obtain ⟨D, hD, hd⟩ := exists_dense
  refine not_star hd (star_of_mem_csm (h D inferInstance inferInstance ⟨inferInstance,
    inferInstance, range fun x : D ↦ {x}, countable_range _,
    fun U _ x hx ↦ ⟨{x}, mem_range_self x, rfl, ?_⟩⟩))
  exact singleton_subset_iff.2 hx

end TopologyByExample.OpenProblems.Resolved.CompactMetrizableClass
