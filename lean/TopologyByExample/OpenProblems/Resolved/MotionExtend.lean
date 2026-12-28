/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Data.Set.Countable
public import TopologyByExample.OpenProblems.Resolved.MotionSystem
import Mathlib.Algebra.Group.Subgroup.Lattice
import Mathlib.Algebra.Group.Subgroup.Map
import Mathlib.Algebra.Order.Group.Action.Synonym
import Mathlib.Order.Filter.AtTopBot.Basic
import Mathlib.Order.Filter.Finite
import Mathlib.Tactic

/-!
# Extension of an almost disjoint system with motions

Let `𝒟` be a countable almost disjoint system with motions for the action of a locally finite group
`G` on a countable set `X`. We construct an infinite set `D` such that `𝒟` together with the images
of `D` under `G` is again a system of this kind. The set `D` can be chosen outside a given
countable family. For a given permutation `h` of `X` that does not come from `G` it can also be
chosen such that `h(D)` is not one of the images of `D` under `G`.

The set `D` is the union of a generic sequence of finite approximations.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter
open scoped Pointwise

namespace TopologyByExample.OpenProblems.Resolved.Motion

variable {G X : Type} [Group G] [MulAction G X] {Φ : Frame G X} {𝒟 : Set (Set X)}

/-- The group is countable. -/
public theorem Frame.countable (Φ : Frame G X) : Countable G := by
  have h1 : (⋃ n, (Φ.lev n : Set G)) = univ := eq_univ_of_forall fun g ↦ mem_iUnion.2 (Φ.exh g)
  exact countable_univ_iff.1 (h1 ▸ countable_iUnion fun n ↦ (Φ.fin n).countable)

/-- A generic sequence of approximations for countably many conditions. -/
theorem exists_generic (c₀ : Cond Φ 𝒟) (𝒰 : Set (Cond Φ 𝒟 → Prop)) (h𝒰 : 𝒰.Countable)
    (hU : ∀ U ∈ 𝒰, ∀ d, Ext c₀ d → ∃ e, Ext d e ∧ U e) :
    ∃ f : ℕ → Cond Φ 𝒟, (∀ m n, m ≤ n → Ext (f m) (f n)) ∧ ∀ U ∈ 𝒰, ∃ n, U (f n) := by
  rcases 𝒰.eq_empty_or_nonempty with rfl | hne
  · exact ⟨fun _ ↦ c₀, fun _ _ _ ↦ .refl c₀, fun U hU ↦ absurd hU (notMem_empty U)⟩
  obtain ⟨u, rfl⟩ := h𝒰.exists_eq_range hne
  have h1 (n : ℕ) (d : {d // Ext c₀ d}) : ∃ e : {d // Ext c₀ d}, Ext d.val e.val ∧ u n e.val := by
    obtain ⟨e, he, hue⟩ := hU (u n) ⟨n, rfl⟩ d d.property
    exact ⟨⟨e, d.property.trans he⟩, he, hue⟩
  choose s hs hsu using h1
  let f (n : ℕ) : {d // Ext c₀ d} := Nat.rec ⟨c₀, .refl c₀⟩ s n
  refine ⟨fun n ↦ (f n).val, fun m n hmn ↦ ?_, ?_⟩
  · induction n, hmn using Nat.le_induction with
    | base => exact .refl _
    | succ n _ ih => exact ih.trans (hs n (f n))
  · rintro _ ⟨n, rfl⟩
    exact ⟨n + 1, hsu n (f n)⟩

theorem countable_small [Countable X] (h𝒟 : 𝒟.Countable) : {C | Small 𝒟 C}.Countable := by
  have h1 : {F : Set X | F.Finite ∧ F ⊆ univ}.Countable :=
    countable_ofPred_finite_subset countable_univ
  refine ((h1.prod (countable_ofPred_finite_subset h𝒟)).image
    fun p : Set X × Set (Set X) ↦ p.1 ∪ ⋃₀ p.2).mono ?_
  rintro _ ⟨F, 𝓕, h2, h3, h4, rfl⟩
  exact ⟨(F, 𝓕), ⟨⟨h2, subset_univ F⟩, h3, h4⟩, rfl⟩

/-! ### The conditions on the generic sequence -/

/-- The new member and its translates by the finite set `K` allow a motion from `a` to `b`. -/
def Moves (Φ : Frame G X) (𝒟 : Set (Set X)) (C : Set X) (K : Finset G) (a b : X) (m : ℕ)
    (c : Cond Φ 𝒟) : Prop :=
  a ∈ C ∪ (K : Set G) • c.E ∨ b ∈ C ∪ (K : Set G) • c.E ∨
    ∃ t, Φ.ret m t = 1 ∧ (∀ x ∈ C, t • x = x) ∧ t • a = b ∧ ∀ k ∈ K, k⁻¹ * t * k ∈ c.H

theorem small_smul (𝒟 : Set (Set X)) (c : Cond Φ 𝒟) {C : Set X} (hC : Small 𝒟 C) (K : Finset G) :
    Small 𝒟 (C ∪ (K : Set G) • c.E) :=
  hC.union (small_of_finite 𝒟 (K.finite_toSet.smul c.fin))

theorem exists_moves (h𝒟 : System Φ 𝒟) {C : Set X} (hC : Small 𝒟 C) (K : Finset G) (a b : X)
    (m : ℕ) (c : Cond Φ 𝒟) : ∃ d, Ext c d ∧ Moves Φ 𝒟 C K a b m d := by
  by_cases ha : a ∈ C ∪ (K : Set G) • c.E
  · exact ⟨c, .refl c, .inl ha⟩
  by_cases hb : b ∈ C ∪ (K : Set G) • c.E
  · exact ⟨c, .refl c, .inr (.inl hb)⟩
  obtain ⟨t, ht, htC, hta⟩ := h𝒟.move _ (small_smul 𝒟 c hC K) a ha b hb (max m c.n)
  have hret (n : ℕ) (hn : n ≤ max m c.n) : Φ.ret n t = 1 := by
    rw [← Φ.ret_ret n _ hn, ht, map_one]
  obtain ⟨N, hcN, hN⟩ := ((eventually_ge_atTop c.n).and ((K.finite_toSet.eventually_all).2
    fun k _ ↦ show ∀ᶠ N in atTop, k⁻¹ * t * k ∈ Φ.lev N by
      obtain ⟨n, hn⟩ := Φ.exh (k⁻¹ * t * k)
      exact (eventually_ge_atTop n).mono fun N h ↦ Φ.mono h hn)).exists
  let L : Subgroup G := Subgroup.closure ((fun k ↦ k⁻¹ * t * k) '' (K : Set G))
  let d : Cond Φ 𝒟 :=
    { c with
      H := c.H ⊔ L
      n := N
      le := by
        refine sup_le (c.le.trans (Φ.mono hcN)) ((Subgroup.closure_le _).2 ?_)
        rintro _ ⟨k, hk, rfl⟩
        exact hN k hk
      fix := by
        intro g hg x hx
        have h1 : c.H ⊔ L ≤ MulAction.stabilizer G x := by
          refine sup_le (fun k hk ↦ c.fix k hk x hx) ((Subgroup.closure_le _).2 ?_)
          rintro _ ⟨k, hk, rfl⟩
          change (k⁻¹ * t * k) • x = x
          rw [mul_smul, mul_smul, htC _ (.inr (smul_mem_smul hk hx)), inv_smul_smul]
        exact h1 hg }
  refine ⟨d, { Ext.refl c with H := le_sup_left, n := hcN, ret := ?_ }, .inr (.inr
    ⟨t, hret m (le_max_left _ _), fun x hx ↦ htC x (.inl hx), hta, fun k hk ↦
      Subgroup.mem_sup_right (Subgroup.subset_closure ⟨k, hk, rfl⟩)⟩)⟩
  intro g hg
  have h1 : c.H ⊔ L ≤ c.H.comap (Φ.ret c.n) := by
    refine sup_le (Ext.refl c).ret ((Subgroup.closure_le _).2 ?_)
    rintro _ ⟨k, hk, rfl⟩
    change Φ.ret c.n (k⁻¹ * t * k) ∈ c.H
    rw [map_mul, map_mul, map_inv, hret c.n (le_max_right _ _), mul_one, inv_mul_cancel]
    exact c.H.one_mem
  exact h1 hg

theorem exists_add (h𝒟 : System Φ 𝒟) (c : Cond Φ 𝒟) {F : Set X} (hF : F.Finite) :
    ∃ d, Ext c d ∧ ∃ y ∈ d.E, y ∉ F ∧ y ∉ c.Z := by
  obtain ⟨y, hy, h1⟩ := h𝒟.rich (c.small.union (small_of_finite 𝒟 (c.finite_orbit.union hF))) c.le
  exact ⟨_, c.ext_add (fun h ↦ hy (.inl h)) (fun h ↦ hy (.inr (.inl h))) h1, y, .inr rfl,
    fun h ↦ hy (.inr (.inr h)), fun h ↦ hy (.inl h)⟩

/-- The new member is different from the given set. -/
def Differs (A : Set X) (c : Cond Φ 𝒟) : Prop := (∃ b ∈ A, b ∈ c.Z ∧ b ∉ c.E) ∨ ∃ y ∈ c.E, y ∉ A

theorem exists_differs (h𝒟 : System Φ 𝒟) (A : Set X) (c : Cond Φ 𝒟) :
    ∃ d, Ext c d ∧ Differs A d := by
  by_cases hA : A ⊆ c.Z
  · obtain ⟨d, hd, y, hy, -, h1⟩ := exists_add h𝒟 c finite_empty
    exact ⟨d, hd, .inr ⟨y, hy, fun h ↦ h1 (hA h)⟩⟩
  · obtain ⟨b, hb, hbZ⟩ := not_subset.1 hA
    exact ⟨_, c.ext_widen (small_of_finite 𝒟 (finite_singleton b)), .inl
      ⟨b, hb, .inr rfl, fun h ↦ hbZ (c.sub h)⟩⟩

/-- There are two points outside the given small set and outside the translates of the new
member. -/
def Leaves (C : Set X) (K : Finset G) (c : Cond Φ 𝒟) : Prop :=
  ∃ x ∉ C, ∃ y ∉ C, x ≠ y ∧ ∀ k ∈ K, (k⁻¹ • x ∈ c.Z ∧ k⁻¹ • x ∉ c.E) ∧
    k⁻¹ • y ∈ c.Z ∧ k⁻¹ • y ∉ c.E

theorem exists_leaves (h𝒟 : System Φ 𝒟) {C : Set X} (hC : Small 𝒟 C) (K : Finset G)
    (c : Cond Φ 𝒟) : ∃ d, Ext c d ∧ Leaves C K d := by
  obtain ⟨x, hx, y, hy, hxy⟩ := h𝒟.co _ (small_smul 𝒟 c hC K)
  have h1 : (((K : Set G)⁻¹) • ({x, y} : Set X)).Finite :=
    K.finite_toSet.inv.smul (toFinite {x, y})
  have h2 (z : X) (hz : z ∉ C ∪ (K : Set G) • c.E) (k : G) (hk : k ∈ K) : k⁻¹ • z ∉ c.E :=
    fun h ↦ hz (.inr ⟨k, hk, _, h, smul_inv_smul k z⟩)
  refine ⟨_, c.ext_widen (small_of_finite 𝒟 h1), x, fun h ↦ hx (.inl h), y, fun h ↦ hy (.inl h),
    hxy, fun k hk ↦ ⟨⟨.inr ?_, h2 x hx k hk⟩, .inr ?_, h2 y hy k hk⟩⟩
  · exact smul_mem_smul (Set.inv_mem_inv.2 hk) (.inl rfl)
  · exact smul_mem_smul (Set.inv_mem_inv.2 hk) (.inr rfl)

/-- The small sets of the extended system. -/
theorem small_split {D C : Set X} (hC : Small (𝒟 ∪ range fun g : G ↦ g • D) C) :
    ∃ (C₀ : Set X) (K : Finset G), Small 𝒟 C₀ ∧ C = C₀ ∪ (K : Set G) • D := by
  obtain ⟨F, 𝓕, hF, h𝓕, h1, rfl⟩ := hC
  have h2 : ∀ B ∈ 𝓕 \ 𝒟, ∃ g : G, g • D = B := fun B hB ↦ (h1 hB.1).resolve_left hB.2
  choose! k hk using h2
  have hK : (k '' (𝓕 \ 𝒟)).Finite := h𝓕.sdiff.image k
  refine ⟨F ∪ ⋃₀ (𝓕 ∩ 𝒟), hK.toFinset, ⟨F, 𝓕 ∩ 𝒟, hF, h𝓕.inter_of_left 𝒟, inter_subset_right, rfl⟩,
    ?_⟩
  rw [hK.coe_toFinset]
  ext x
  constructor
  · rintro (hx | ⟨B, hB, hx⟩)
    · exact .inl (.inl hx)
    · by_cases h3 : B ∈ 𝒟
      · exact .inl (.inr ⟨B, ⟨hB, h3⟩, hx⟩)
      · rw [← hk B ⟨hB, h3⟩] at hx
        obtain ⟨y, hy, rfl⟩ := hx
        exact .inr (smul_mem_smul ⟨B, ⟨hB, h3⟩, rfl⟩ hy)
  · rintro ((hx | ⟨B, hB, hx⟩) | ⟨_, ⟨B, hB, rfl⟩, y, hy, rfl⟩)
    · exact .inl hx
    · exact .inr ⟨B, hB.1, hx⟩
    · refine .inr ⟨B, hB.1, ?_⟩
      have h3 : k B • y ∈ k B • D := smul_mem_smul_set hy
      rwa [hk B hB] at h3

/-- The extension of a countable system by the images of one set. -/
public theorem exists_extension [Countable X] (h𝒟 : System Φ 𝒟) (h𝒟c : 𝒟.Countable)
    {𝒜 : Set (Set X)} (h𝒜 : 𝒜.Countable) (h : Equiv.Perm X) : ∃ D ∉ 𝒜,
      System Φ (𝒟 ∪ range fun g : G ↦ g • D) ∧
        ((∀ g : G, ∃ p, h p ≠ g • p) → ∀ g : G, h '' D ≠ g • D) := by
  have := Φ.countable
  obtain ⟨c₀, hc₀⟩ : ∃ c₀ : Cond Φ 𝒟, ∀ d, Ext c₀ d → ∀ g : G, ∃ e, Ext d e ∧
      ((∀ g : G, ∃ p, h p ≠ g • p) → Refutes h e g) := by
    by_cases hh : ∀ g : G, ∃ p, h p ≠ g • p
    · obtain ⟨c, hc⟩ := exists_start h𝒟 hh
      exact ⟨c, fun d hd g ↦ (hc d hd g).imp fun e he ↦ ⟨he.1, fun _ ↦ he.2⟩⟩
    · exact ⟨.start Φ 𝒟 0, fun d _ g ↦ ⟨d, .refl d, fun h1 ↦ absurd h1 hh⟩⟩
  have hS := (countable_small h𝒟c).to_subtype
  have h𝒟c' := h𝒟c.to_subtype
  obtain ⟨f, hf, hU⟩ := exists_generic c₀
    (range (fun (g : G) (c : Cond Φ 𝒟) ↦ g ∈ Φ.lev c.n) ∪
      range (fun (D : 𝒟) (c : Cond Φ 𝒟) ↦ D.val ⊆ c.Z) ∪
      range (fun (F : Finset X) (c : Cond Φ 𝒟) ↦ ∃ y ∈ c.E, y ∉ F) ∪
      range (fun (p : {C | Small 𝒟 C} × Finset G × X × X × ℕ) ↦
        Moves Φ 𝒟 p.1 p.2.1 p.2.2.1 p.2.2.2.1 p.2.2.2.2) ∪
      (fun (A : Set X) (c : Cond Φ 𝒟) ↦ Differs A c) '' 𝒜 ∪
      range (fun (p : {C | Small 𝒟 C} × Finset G) (c : Cond Φ 𝒟) ↦ Leaves p.1.val p.2 c) ∪
      range (fun (g : G) (c : Cond Φ 𝒟) ↦ (∀ g : G, ∃ p, h p ≠ g • p) → Refutes h c g))
    ((((((countable_range _).union (countable_range _)).union (countable_range _)).union
      (countable_range _)).union (h𝒜.image _)).union (countable_range _) |>.union
        (countable_range _)) (by
      rintro _ ((((((⟨g, rfl⟩ | ⟨D, rfl⟩) | ⟨F, rfl⟩) | ⟨p, rfl⟩) | ⟨A, -, rfl⟩) | ⟨p, rfl⟩) |
        ⟨g, rfl⟩) d hd
      · obtain ⟨n, hn⟩ := Φ.exh g
        exact ⟨_, d.ext_lift (le_max_left d.n n), Φ.mono (le_max_right _ _) hn⟩
      · exact ⟨_, d.ext_widen (small_of_mem D.property), subset_union_right⟩
      · obtain ⟨e, he, y, hy, hyF, -⟩ := exists_add h𝒟 d F.finite_toSet
        exact ⟨e, he, y, hy, hyF⟩
      · exact exists_moves h𝒟 p.1.property _ _ _ _ d
      · exact exists_differs h𝒟 A d
      · exact exists_leaves h𝒟 p.1.property p.2 d
      · exact hc₀ d hd g)
  let D : Set X := ⋃ n, (f n).E
  have hsub (n : ℕ) : (f n).E ⊆ D := subset_iUnion (fun n ↦ (f n).E) n
  have hdec {x : X} (hx : x ∈ D) {n : ℕ} (hn : x ∈ (f n).Z) : x ∈ (f n).E := by
    obtain ⟨m, hm⟩ := mem_iUnion.1 hx
    rw [← (hf n _ (le_max_left n m)).E]
    exact ⟨(hf m _ (le_max_right n m)).sub hm, hn⟩
  have hfix {n : ℕ} {g : G} (hg : g ∈ (f n).H) {x : X} (hx : x ∈ D) : g • x = x := by
    obtain ⟨m, hm⟩ := mem_iUnion.1 hx
    exact (f (max n m)).fix g ((hf n _ (le_max_left n m)).H hg) x
      ((hf m _ (le_max_right n m)).sub hm)
  have halt (g : G) : (∀ x ∈ D, g • x = x) ∨ {y | y ∈ D ∧ g • y ∈ D}.Finite := by
    obtain ⟨n, hn⟩ := hU _ (.inl (.inl (.inl (.inl (.inl (.inl ⟨g, rfl⟩))))))
    by_cases h1 : ∃ y ∈ D, g • y ∈ D ∧ y ∉ (f n).E
    · obtain ⟨y, hy, hgy, hyn⟩ := h1
      obtain ⟨m, hm⟩ := mem_iUnion.1 hy
      obtain ⟨k, hk⟩ := mem_iUnion.1 hgy
      let N := max n (max m k)
      have h2 := (hf m N ((le_max_left _ _).trans (le_max_right _ _))).sub hm
      have h3 := (hf k N ((le_max_right _ _).trans (le_max_right _ _))).sub hk
      exact .inl fun x hx ↦ hfix ((hf n N (le_max_left _ _)).fresh y h2 hyn g hn h3) hx
    · push Not at h1
      exact .inr ((f n).fin.subset fun y hy ↦ h1 y hy.1 hy.2)
  have hinf : D.Infinite := fun hfin ↦ by
    obtain ⟨n, y, hy, hyF⟩ := hU _ (.inl (.inl (.inl (.inl (.inr ⟨hfin.toFinset, rfl⟩)))))
    exact hyF (hfin.mem_toFinset.2 (hsub n hy))
  have hmix (B : Set X) (hB : B ∈ 𝒟) (k : G) : (B ∩ k • D).Finite := by
    obtain ⟨n, hn⟩ := hU _ (.inl (.inl (.inl (.inl (.inl (.inr
      ⟨⟨k⁻¹ • B, h𝒟.inv _ B hB⟩, rfl⟩))))))
    refine ((f n).fin.smul_set (a := k)).subset ?_
    rintro _ ⟨hx, y, hy, rfl⟩
    refine smul_mem_smul_set (hdec hy (hn ?_))
    rw [mem_smul_set_iff_inv_smul_mem, inv_inv]
    exact hx
  refine ⟨D, fun hD ↦ ?_, ⟨?_, ?_, ?_, ?_, ?_⟩, fun hh g hg ↦ ?_⟩
  · obtain ⟨n, ⟨b, hb, hbZ, hbE⟩ | ⟨y, hy, hyD⟩⟩ := hU _ (.inl (.inl (.inr ⟨D, hD, rfl⟩)))
    · exact hbE (hdec hb hbZ)
    · exact hyD (hsub n hy)
  · rintro g _ (hB | ⟨k, rfl⟩)
    · exact .inl (h𝒟.inv g _ hB)
    · exact .inr ⟨g * k, mul_smul g k D⟩
  · rintro _ (hB | ⟨k, rfl⟩)
    · exact h𝒟.inf _ hB
    · exact hinf.image (MulAction.injective k).injOn
  · rintro _ (hB | ⟨g, rfl⟩) _ (hB' | ⟨k, rfl⟩) hne
    · exact h𝒟.ad _ hB _ hB' hne
    · exact hmix _ hB k
    · exact inter_comm _ _ ▸ hmix _ hB' g
    · rcases halt (k⁻¹ * g) with h1 | h1
      · refine absurd (image_congr fun x hx ↦ ?_) hne
        have h2 := h1 x hx
        rwa [mul_smul, inv_smul_eq_iff] at h2
      · refine (h1.smul_set (a := g)).subset ?_
        rintro _ ⟨⟨y, hy, rfl⟩, z, hz, hzy⟩
        refine smul_mem_smul_set ⟨hy, ?_⟩
        have h2 : (k⁻¹ * g) • y = z := by
          rw [mul_smul, inv_smul_eq_iff]
          exact hzy.symm
        rwa [h2]
  · intro C hC a ha b hb m
    obtain ⟨C₀, K, hC₀, rfl⟩ := small_split hC
    obtain ⟨n, hn⟩ := hU _ (.inl (.inl (.inl (.inr ⟨(⟨C₀, hC₀⟩, K, a, b, m), rfl⟩))))
    have h1 : C₀ ∪ (K : Set G) • (f n).E ⊆ C₀ ∪ (K : Set G) • D :=
      union_subset_union_right _ (smul_subset_smul_left (hsub n))
    rcases hn with hn | hn | ⟨t, ht, htC, hta, htK⟩
    · exact absurd (h1 hn) ha
    · exact absurd (h1 hn) hb
    · refine ⟨t, ht, ?_, hta⟩
      rintro _ (hx | ⟨k, hk, y, hy, rfl⟩)
      · exact htC _ hx
      · have h2 := hfix (htK k hk) hy
        rwa [mul_smul, mul_smul, inv_smul_eq_iff] at h2
  · intro C hC
    obtain ⟨C₀, K, hC₀, rfl⟩ := small_split hC
    obtain ⟨n, x, hx, y, hy, hxy, hK⟩ := hU _ (.inl (.inr ⟨(⟨C₀, hC₀⟩, K), rfl⟩))
    refine ⟨x, ?_, y, ?_, hxy⟩
    · rintro (h1 | ⟨k, hk, z, hz, rfl⟩)
      · exact hx h1
      · obtain ⟨⟨h2, h3⟩, -⟩ := hK k hk
        simp only [inv_smul_smul] at h2 h3
        exact h3 (hdec hz h2)
    · rintro (h1 | ⟨k, hk, z, hz, rfl⟩)
      · exact hy h1
      · obtain ⟨-, h2, h3⟩ := hK k hk
        simp only [inv_smul_smul] at h2 h3
        exact h3 (hdec hz h2)
  · obtain ⟨n, hn⟩ := hU _ (.inr ⟨g, rfl⟩)
    obtain ⟨y, hy, z, hz, hzE, hzy⟩ := hn hh
    have h1 : h y ∈ g • D := hg ▸ mem_image_of_mem h (hsub n hy)
    rw [← hzy, smul_mem_smul_set_iff] at h1
    exact hzE (hdec h1 hz)

end TopologyByExample.OpenProblems.Resolved.Motion
