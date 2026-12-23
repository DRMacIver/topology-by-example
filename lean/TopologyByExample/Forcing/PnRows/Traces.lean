/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PnRows.FamilyPoset
public import TopologyByExample.Forcing.HechlerSouslin.Colour
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.Layer010
import TopologyByExample.Forcing.Examples.NSVGammaNDefs
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base

/-!
# Countable traces on the poset of finite families of incomparable blocks

Bound the indices in the countable set of tests by a countable ordinal `γ`. An index below
`γ` codes itself. For an index above the cut, record a representative for each pair of
positions in two blocks. There are only finitely many pairs and each has countably many
possible representatives. A condition is coded by a finite set of such codes. We need only
one condition for each realised code.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PnRows

open TransitiveModel Runs

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R I g γ : ZFSet.{u}} {m : ℕ}

/-- Countably many internal codes for elements of `I`. Two elements with a common code
are related by `r`. Neither the relation `r` nor a choice of codes has to be internal. -/
private def Codes (V : Set ZFSet.{u}) (I : ZFSet.{u})
    (r : ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∃ B ∈ V, IsCountableIn V B ∧ ∃ S : ZFSet.{u} → ZFSet.{u} → Prop, Definable2 V S ∧
    (∀ x ∈ I, ∃ b ∈ B, S b x) ∧
    ∀ b ∈ B, ∀ x ∈ I, ∀ y ∈ I, S b x → S b y → r x y

private theorem Codes.combine {r s t : ZFSet.{u} → ZFSet.{u} → Prop}
    (hr : Codes V I r) (hs : Codes V I s)
    (h : ∀ x ∈ I, ∀ y ∈ I, r x y → s x y → t x y) : Codes V I t := by
  obtain ⟨B, hB, hcB, U, hU, hu, hu'⟩ := hr
  obtain ⟨C, hC, hcC, W, hW, hw, hw'⟩ := hs
  let T (d x : ZFSet.{u}) := ∃ b ∈ B, ∃ c ∈ C, d = ZFSet.pair b c ∧ U b x ∧ W c x
  have hT : Definable2 V T := by zfdef [hU, hW]
  refine ⟨_, prod_mem hB hC, isCountableIn_prod hB hC hcB hcC, T, hT, ?_, ?_⟩
  · intro x hx
    obtain ⟨b, hb, hub⟩ := hu x hx
    obtain ⟨c, hc, hwc⟩ := hw x hx
    exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hb, hc⟩, b, hb, c, hc, rfl, hub, hwc⟩
  · rintro d - x hx y hy ⟨b, hb, c, hc, rfl, hub, hwc⟩ ⟨b', -, c', -, he, hub', hwc'⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h x hx y hy (hu' b hb x hx y hy hub hub') (hw' c hc x hx y hy hwc hwc')

/-- Choose one representative in `I` for every realised code. -/
private theorem Codes.representatives {r : ZFSet.{u} → ZFSet.{u} → Prop}
    (h : Codes V I r) (hI : I ∈ V) :
    ∃ L ∈ V, L ⊆ I ∧ IsCountableIn V L ∧ ∀ x ∈ I, ∃ y ∈ L, r x y := by
  obtain ⟨B, hB, hcB, U, hU, hu, hu'⟩ := h
  let C := ZFSet.sep (fun b ↦ ∃ x ∈ I, U b x) B
  have hC : C ∈ V := sep_mem_of_definable (by zfdef [hU]) hB
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable hC hI hU fun b hb ↦
    (ZFSet.mem_sep.mp hb).2
  refine ⟨ran f, ran_mem hf, fun p hp ↦ ?_, isCountableIn_of_hasSurjectionIn (ran_mem hf) hC
    ⟨f, hf, ⟨fun z hz ↦ ?_, hff.2⟩, fun q hq ↦ ?_⟩
      (isCountableIn_of_subset hC hB ZFSet.sep_subset hcB), fun x hx ↦ ?_⟩
  · obtain ⟨b, hb⟩ := mem_ran.mp hp
    exact (ZFSet.pair_mem_prod.mp (hff.1 hb)).2
  · obtain ⟨b, hb, q, -, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hb, mem_ran.mpr ⟨b, hz⟩⟩
  · obtain ⟨b, hb⟩ := mem_ran.mp hq
    exact ⟨b, (ZFSet.pair_mem_prod.mp (hff.1 hb)).1, hb⟩
  · obtain ⟨b, hb, hbx⟩ := hu x hx
    have hbc : b ∈ C := ZFSet.mem_sep.mpr ⟨hb, x, hx, hbx⟩
    exact ⟨apply f b, mem_ran.mpr ⟨b, pair_apply_mem (isFunction_of_isFunc hff)
      ((dom_eq_of_isFunc hff).symm ▸ hbc)⟩,
      hu' b hb x hx _ (apply_mem_codomain hff hbc) hbx (hfs b hbc)⟩

/-- Extend the code of an index to the code of a finite set of indices. -/
private theorem Codes.lift {r : ZFSet.{u} → ZFSet.{u} → Prop} (h : Codes V I r)
    {P : ZFSet.{u}} (hp : ∀ p ∈ P, p ⊆ I ∧ {x | x ∈ p}.Finite)
    {s : ZFSet.{u} → ZFSet.{u} → Prop}
    (hs : ∀ p ∈ P, ∀ q ∈ P, (∀ x ∈ p, ∃ y ∈ q, r x y) →
      (∀ y ∈ q, ∃ x ∈ p, r y x) → s p q) : Codes V P s := by
  classical
  obtain ⟨B, hB, hcB, U, hU, hu, hu'⟩ := h
  let T (d p : ZFSet.{u}) := (∀ x ∈ p, ∃ b ∈ d, U b x) ∧ (∀ b ∈ d, ∃ x ∈ p, U b x)
  have hT : Definable2 V T := by zfdef [hU]
  have hw := omega_mem (M := V)
  refine ⟨_, b3FinSubsetsIn_mem hB, b3_hasInjectionIn_finSubsetsIn hB hw
    (isCardinalIn_alephNatIn 0) (fun _ h ↦ h) hcB, T, hT, ?_, ?_⟩
  · intro p hpp
    obtain ⟨hpi, hpf⟩ := hp p hpp
    choose f hf hfu using fun x : {x : ZFSet.{u} // x ∈ p} ↦ hu x.val (hpi x.property)
    let : Fintype {x : ZFSet.{u} // x ∈ p} := hpf.fintype
    obtain ⟨d, hd, hd'⟩ := CccPrecaliber.exists_finite_mem hB (Finset.univ.image f) fun b hb ↦ by
      obtain ⟨x, -, rfl⟩ := Finset.mem_image.mp hb
      exact hf x
    refine ⟨d, hd, fun x hx ↦ ⟨_, (hd' _).mpr
      (Finset.mem_image.mpr ⟨⟨x, hx⟩, Finset.mem_univ _, rfl⟩), hfu _⟩, fun b hb ↦ ?_⟩
    obtain ⟨x, -, rfl⟩ := Finset.mem_image.mp ((hd' b).mp hb)
    exact ⟨x.val, x.property, hfu x⟩
  · intro d hd p hpp q hqp htp htq
    have key (a b : ZFSet.{u}) (ha : a ∈ P) (hb : b ∈ P) (h1 : T d a) (h2 : T d b) :
        ∀ x ∈ a, ∃ y ∈ b, r x y := by
      intro x hx
      obtain ⟨c, hc, hcx⟩ := h1.1 x hx
      obtain ⟨y, hy, hcy⟩ := h2.2 c hc
      exact ⟨y, hy, hu' c (((mem_b3FinSubsetsIn hB).mp hd).2.1 hc)
        x ((hp a ha).1 hx) y ((hp b hb).1 hy) hcx hcy⟩
    exact hs p hpp q hqp (key p q hpp hqp htp htq) (key q p hqp hpp htq htp)

omit [TransitiveModel V] in
private theorem Codes.mono {r s : ZFSet.{u} → ZFSet.{u} → Prop} (h : Codes V I r)
    (hs : ∀ x ∈ I, ∀ y ∈ I, r x y → s x y) : Codes V I s := by
  obtain ⟨B, hB, hcB, U, hU, hu, hu'⟩ := h
  exact ⟨B, hB, hcB, U, hU, hu, fun b hb x hx y hy h1 h2 ↦
    hs x hx y hy (hu' b hb x hx y hy h1 h2)⟩

/-- A code for one pair of positions. Only its effect on the high indices is needed. -/
private theorem codes_below (h : IsBlocks V I g m) (hR : R ∈ V) (hγ : γ ∈ aleph1In V)
    {i j : ℕ} (hf : Few V R g I (zfNat i) (zfNat j)) :
    Codes V I (fun x y ↦ x ∉ γ → y ∉ γ → ∀ k ∈ I, k ∈ γ →
      (Below V R g (zfNat i) (zfNat j) k x ↔ Below V R g (zfNat i) (zfNat j) k y)) := by
  have hγV := trans aleph1In_mem hγ
  have hI := h.mem
  have hw := omega_mem (M := V)
  have hd := definable_below hR h.num_mem (trans hw (zfNat_mem_omega i))
    (trans hw (zfNat_mem_omega j))
  obtain ⟨B, hB, -, hcB, hb⟩ := hf γ hγ
  let U (b x : ZFSet.{u}) := x ∉ γ → ∀ k ∈ I, k ∈ γ →
    (Below V R g (zfNat i) (zfNat j) k x ↔ Below V R g (zfNat i) (zfNat j) k b)
  have hU : Definable2 V U := by zfdef [hd]
  refine ⟨B, hB, hcB, U, hU, fun x hx ↦ ?_, fun b _ x _ y _ hx hy h1 h2 k hk hkγ ↦
    (hx h1 k hk hkγ).trans (hy h2 k hk hkγ).symm⟩
  by_cases hxγ : x ∈ γ
  · obtain ⟨l, hl, hγl⟩ := h.cofinal γ hγ
    obtain ⟨b, hb, -⟩ := hb l hl (ZFSet.mem_asymm hγl)
    exact ⟨b, hb, fun hn ↦ (hn hxγ).elim⟩
  obtain ⟨b, hb, h⟩ := hb x hx hxγ
  exact ⟨b, hb, fun _ ↦ h⟩

/-- Indices in the test set are below the cut. A common code implies agreement on
the two directed links, except for repetitions of the very same index. -/
private def Clear (V : Set ZFSet.{u}) [TransitiveModel V] (R g k x : ZFSet.{u}) : Prop :=
  k ≠ x → ¬ Link V R g k x ∧ ¬ Link V R g x k

private theorem codes_clear (h : IsBlocks V I g m) (hT : IsTreeOrder V R) (hR : R ∈ V)
    (hγ : γ ∈ aleph1In V) (hf : ∀ i < m, ∀ j < m, Few V R g I (zfNat i) (zfNat j)) :
    Codes V I (fun x y ↦ ∀ k ∈ I, k ∈ γ → Clear V R g k y → Clear V R g k x) := by
  have hγV := trans aleph1In_mem hγ
  have aux (l : List (ℕ × ℕ)) (hl : ∀ p ∈ l, p.1 < m ∧ p.2 < m) :
      Codes V I (fun x y ↦ x = y ∨ (x ∉ γ ∧ y ∉ γ ∧ ∀ p ∈ l, ∀ k ∈ I, k ∈ γ →
        (Below V R g (zfNat p.1) (zfNat p.2) k x ↔
          Below V R g (zfNat p.1) (zfNat p.2) k y))) := by
    induction l with
    | nil =>
      let U (b x : ZFSet.{u}) := (x ∈ γ ∧ b = x) ∨ (x ∉ γ ∧ b = γ)
      have hU : Definable2 V U := by zfdef
      refine ⟨_, union_mem hγV (singleton_mem hγV), isCountableIn_union hγV
        (singleton_mem hγV) (isCountableIn_of_mem_aleph1In hγ) (isCountableIn_singleton hγV),
        U, hU, fun x _ ↦ ?_, fun b _ x _ y _ hx hy ↦ ?_⟩
      · by_cases hx : x ∈ γ
        · exact ⟨x, ZFSet.mem_union.mpr (.inl hx), Or.inl ⟨hx, rfl⟩⟩
        exact ⟨γ, ZFSet.mem_union.mpr (.inr (ZFSet.mem_singleton.mpr rfl)), Or.inr ⟨hx, rfl⟩⟩
      · rcases hx with ⟨hx, rfl⟩ | ⟨hx, rfl⟩ <;> rcases hy with ⟨hy, he⟩ | ⟨hy, he⟩
        · exact Or.inl he
        · exact (ZFSet.mem_irrefl _ (he ▸ hx : γ ∈ γ)).elim
        · exact (ZFSet.mem_irrefl _ (he.symm ▸ hy : b ∈ b)).elim
        · exact Or.inr ⟨hx, hy, by simp⟩
    | cons p l ih =>
      obtain ⟨hi, hj⟩ := hl p List.mem_cons_self
      refine (ih fun q hq ↦ hl q (List.mem_cons_of_mem _ hq)).combine
        (codes_below h hR hγ (hf _ hi _ hj)) fun x _ y _ hxy hnew ↦ ?_
      rcases hxy with he | ⟨hx, hy, hold⟩
      · exact Or.inl he
      refine Or.inr ⟨hx, hy, fun q hq ↦ ?_⟩
      rcases List.mem_cons.mp hq with rfl | hq
      exacts [hnew hx hy, hold q hq]
  refine (aux (List.range m ×ˢ List.range m) (fun p hp ↦ ?_)).mono ?_
  · obtain ⟨hi, hj⟩ := List.mem_product.mp hp
    exact ⟨List.mem_range.mp hi, List.mem_range.mp hj⟩
  intro y hy x hx hxy k hk hkγ hclear
  rcases hxy with rfl | ⟨hyγ, hxγ, he⟩
  · exact hclear
  have ho := isOrdinal_aleph1In (M := V)
  have hky : k ∈ y := by
    rcases (ho.mem (h.sub hy)).mem_trichotomous (ho.mem hγ) with h' | h' | h'
    exacts [(hyγ h').elim, h' ▸ hkγ, (ho.mem (h.sub hy)).isTransitive.mem_trans hkγ h']
  refine fun _ ↦ ⟨?_, ?_⟩
  · rintro ⟨a, ha, b, hb, i, -, j, -, hai, hbj, hab⟩
    obtain ⟨i', hi, rfl⟩ := h.bound k hk a i hai
    obtain ⟨j', hj, rfl⟩ := h.bound y hy b j hbj
    obtain ⟨a', ha', b', hb', hai', hbj', hab'⟩ :=
      (he (i', j') (List.mem_product.mpr ⟨List.mem_range.mpr hi, List.mem_range.mpr hj⟩)
        k hk hkγ).mp ⟨a, ha, b, hb, hai, hbj, hab⟩
    exact (hclear (fun e ↦ hxγ (e ▸ hkγ))).1 ⟨a', ha', b', hb', _, zfNat_mem_omega i',
      _, zfNat_mem_omega j', hai', hbj', hab'⟩
  · rintro ⟨a, -, b, -, i, -, j, -, hai, hbj, hab⟩
    exact ZFSet.mem_asymm (h.order k hk y hy hky b a j i hbj hai) (hT.lt a b hab).1

/-- The poset of finite sets of pairwise incomparable blocks has countable traces whenever
the individual pairs of positions have countably many traces. -/
theorem hasCountableTraces_familyPoset {hR : R ∈ V} {hI : I ∈ V} {hg : g ∈ V}
    (h : IsBlocks V I g m) (hT : IsTreeOrder V R)
    (hF : ∀ i < m, ∀ j < m, Few V R g I (zfNat i) (zfNat j)) :
    HasCountableTraces V (familyPoset V hR hI hg) := by
  let P := familyPoset V hR hI hg
  intro A hA hAP hAc
  have huc : IsCountableIn V (ZFSet.sUnion A) :=
    isCountableIn_sUnion_of_isCountableIn hA hAc fun p hp ↦
      CccPrecaliber.isCountableIn_of_finite (trans hA hp) (mem_familyPoset.mp (hAP hp)).1.2
  have hus : ZFSet.sUnion A ⊆ aleph1In V := by
    intro k hk
    obtain ⟨p, hp, hkp⟩ := ZFSet.mem_sUnion.mp hk
    exact (mem_familyPoset.mp (hAP hp)).1.1 hkp
  obtain ⟨γ, hγ, hbound⟩ := exists_bound_of_isCountableIn_aleph1 (sUnion_mem hA) hus huc
  have ht := codes_clear h hT hR hγ hF
  let s (p q : ZFSet.{u}) := ∀ t ∈ A, P.Compat t p ↔ P.Compat t q
  refine Codes.representatives (r := s) (ht.lift (fun p hp ↦
    ⟨(mem_familyPoset.mp hp).2.1, (mem_familyPoset.mp hp).1.2⟩) ?_) P.P_mem
  intro p hp q hq hpq hqp t htA
  have htP := hAP htA
  unfold P at *
  rw [familyPoset_compat_iff htP hp, familyPoset_compat_iff htP hq]
  refine ⟨fun htp k hk y hy ↦ ?_, fun htq k hk x hx ↦ ?_⟩
  · obtain ⟨x, hx, h⟩ := hqp y hy
    exact h k ((mem_familyPoset.mp htP).2.1 hk) (hbound k (ZFSet.mem_sUnion.mpr ⟨t, htA, hk⟩))
      (htp k hk x hx)
  · obtain ⟨y, hy, h⟩ := hpq x hx
    exact h k ((mem_familyPoset.mp htP).2.1 hk) (hbound k (ZFSet.mem_sUnion.mpr ⟨t, htA, hk⟩))
      (htq k hk y hy)

assert_standard_axioms hasCountableTraces_familyPoset

end TopologyByExample.Forcing.PnRows
