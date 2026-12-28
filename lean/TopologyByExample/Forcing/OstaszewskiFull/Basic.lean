/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.OstaszewskiTrees.TreeExtend
import TopologyByExample.Forcing.SubOstaszewski.Preserve

/-!
# Systems of neighbourhoods which are hit by families of finite sets

A family of finite sets of countable ordinals is unbounded for a system of neighbourhoods on `ω₁`
if finitely many sets of the system never meet all its members. Let `w` be a natural number or `∞`.
The family is narrow if the size of its members is bounded by some natural number `k ≤ w`; if
`w = ∞`, then all families of subsets of one countable ordinal are narrow as well. The system has
hits of width `w` if all neighbourhoods of all late points contain members of each unbounded narrow
family. If `w` is at least one, then such a system is dense and countably compact.

The systems with `w = ∞` are called full. The case `w = 1`, where the families consist of single
points, does not bound the number `𝔟`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski

open TransitiveModel PPointLimit

section Definitions

variable (N : Set ZFSet.{u}) [TransitiveModel N]

/-- The finite sets of indices of sets of a system. -/
@[expose] noncomputable def codes : ZFSet.{u} :=
  finSubsetsIn N (ZFSet.prod (aleph1In N) ZFSet.omega)

/-- The finite sets of countable ordinals. -/
@[expose] noncomputable def finSets : ZFSet.{u} := finSubsetsIn N (aleph1In N)

/-- The set `F` misses the sets with an index in `c`. -/
@[expose] def Miss (T c F : ZFSet.{u}) : Prop := ∀ x ∈ F, ¬ Cov N T c x

/-- No finitely many sets of the system meet all members of `Y`. -/
@[expose] def Unbdd (T Y : ZFSet.{u}) : Prop := ∀ c ∈ codes N, ∃ F ∈ Y, Miss N T c F

/-- The members of `Y` are subsets of one countable ordinal or have bounded size. -/
@[expose] def Small (Y : ZFSet.{u}) : Prop :=
  (∃ β ∈ aleph1In N, ∀ F ∈ Y, F ⊆ β) ∨ ∃ k : ℕ, ∀ F ∈ Y, {x | x ∈ F}.encard ≤ k

end Definitions

/-- The sizes of the members of `Y` are bounded by a natural number `k ≤ w`, or `w` is infinite and
all members are subsets of one countable ordinal. -/
@[expose] def Narrow (w : ℕ∞) (N : Set ZFSet.{u}) [TransitiveModel N] (Y : ZFSet.{u}) : Prop :=
  (w = ⊤ ∧ ∃ β ∈ aleph1In N, ∀ F ∈ Y, F ⊆ β) ∨
    ∃ k : ℕ, (k : ℕ∞) ≤ w ∧ ∀ F ∈ Y, {x | x ∈ F}.encard ≤ k

/-- The set `F` is contained in the set with index `n` attached to `a`. -/
@[expose] def Near (T a n F : ZFSet.{u}) : Prop := ∀ b ∈ F, Nb T a n b

/-- The point `a` is a limit of `Y`, for all `a` after some countable ordinal. -/
@[expose] def HasLimits (N : Set ZFSet.{u}) [TransitiveModel N] (T Y : ZFSet.{u}) : Prop :=
  ∃ β ∈ aleph1In N, ∀ a ∈ aleph1In N, β ∈ a → ∀ n ∈ ZFSet.omega.{u}, ∃ F ∈ Y, Near T a n F

/-- All late points are limits of each narrow unbounded family of finite sets. -/
@[expose] def IsHitIn (w : ℕ∞) (N : Set ZFSet.{u}) [TransitiveModel N] (T : ZFSet.{u}) : Prop :=
  ∀ Y ∈ N, Y ⊆ finSets N → Narrow w N Y → Unbdd N T Y → HasLimits N T Y

/-- All late points are limits of each small unbounded family of finite sets. -/
@[expose] def IsFullIn (N : Set ZFSet.{u}) [TransitiveModel N] (T : ZFSet.{u}) : Prop :=
  ∀ Y ∈ N, Y ⊆ finSets N → Small N Y → Unbdd N T Y → HasLimits N T Y

variable {w : ℕ∞} {N : Set ZFSet.{u}} [TransitiveModel N] {T Y θ K c F : ZFSet.{u}}

theorem codes_mem : codes N ∈ N := finSubsetsIn_mem (prod_mem aleph1In_mem omega_mem)

theorem finSets_mem : finSets N ∈ N := finSubsetsIn_mem aleph1In_mem

theorem mem_codes : c ∈ codes N ↔
    c ⊆ ZFSet.prod (aleph1In N) ZFSet.omega ∧ {x | x ∈ c}.Finite :=
  mem_finSubsetsIn_iff (prod_mem aleph1In_mem omega_mem)

theorem mem_finSets : F ∈ finSets N ↔ F ⊆ aleph1In N ∧ {x | x ∈ F}.Finite :=
  mem_finSubsetsIn_iff aleph1In_mem

theorem Small.mono {A : ZFSet.{u}} (h : Small N A) (hY : Y ⊆ A) : Small N Y :=
  h.imp (fun ⟨β, hβ, h⟩ ↦ ⟨β, hβ, fun F hF ↦ h F (hY hF)⟩) fun ⟨k, h⟩ ↦ ⟨k, fun F hF ↦ h F (hY hF)⟩

theorem narrow_top : Narrow ⊤ N Y ↔ Small N Y := by
  simp [Narrow, Small]

/-- The full systems are the systems with hits of infinite width. -/
theorem isHitIn_top : IsHitIn ⊤ N T ↔ IsFullIn N T := by
  simp only [IsHitIn, IsFullIn, narrow_top]

theorem Narrow.mono_width {v : ℕ∞} (h : Narrow v N Y) (hv : v ≤ w) : Narrow w N Y :=
  h.imp (fun ⟨hw, h⟩ ↦ ⟨top_le_iff.mp (hw ▸ hv), h⟩) fun ⟨k, hk, h⟩ ↦ ⟨k, hk.trans hv, h⟩

/-- Systems with wide hits have narrow hits. -/
theorem IsHitIn.mono_width {v : ℕ∞} (h : IsHitIn w N T) (hv : v ≤ w) : IsHitIn v N T :=
  fun Y hY hYs hn ↦ h Y hY hYs (hn.mono_width hv)

theorem Narrow.mono {A : ZFSet.{u}} (h : Narrow w N A) (hY : Y ⊆ A) : Narrow w N Y :=
  h.imp (fun ⟨hw, β, hβ, h⟩ ↦ ⟨hw, β, hβ, fun F hF ↦ h F (hY hF)⟩)
    fun ⟨k, hk, h⟩ ↦ ⟨k, hk, fun F hF ↦ h F (hY hF)⟩

theorem HasLimits.mono {Z : ZFSet.{u}} (h : HasLimits N T Y) (hY : Y ⊆ Z) : HasLimits N T Z := by
  obtain ⟨β, hβ, h⟩ := h
  refine ⟨β, hβ, fun a ha hβa n hn ↦ ?_⟩
  obtain ⟨F, hF, h⟩ := h a ha hβa n hn
  exact ⟨F, hY hF, h⟩

theorem delta0_cov (W T c x w : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    ∃ a ∈ ρ W, ∃ n ∈ ρ w, ZFSet.pair a n ∈ ρ c ∧ Nb (ρ T) a n (ρ x)) :=
  .bex W (.bex (w + 1) ((PureDelta0.pair_mem 1 0 (c + 2)).and (delta0_nb (T + 2) 1 0 (x + 2))))

theorem delta0_near (T a n F : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Near (ρ T) (ρ a) (ρ n) (ρ F)) :=
  .ball F (delta0_nb (T + 1) (a + 1) (n + 1) 0)

/-- The relation `Near` is definable. -/
theorem definable_near (hT : T ∈ N) : Definable3 N (Near T) :=
  ((delta0_near 3 0 1 2).toDefinable3 (M := N) [T] (by simp [hT])).of_iff fun _ _ ↦ Iff.rfl

/-- The relation `Miss` is definable. -/
theorem definable_miss (hT : T ∈ N) : Definable2 N (Miss N T) :=
  ((PureDelta0.ball 1 (delta0_cov 3 4 1 0 5).not).toDefinable2 (M := N)
    [aleph1In N, T, ZFSet.omega] (by simp [hT, aleph1In_mem, omega_mem])).of_iff
      fun _ _ ↦ Iff.rfl

/-- The empty set is one of the finite sets. -/
theorem empty_mem_finSets : ∅ ∈ finSets N :=
  mem_finSets.mpr ⟨fun x hx ↦ (ZFSet.notMem_empty x hx).elim, by simp⟩

/-- The union of two finite sets is a finite set. -/
theorem union_mem_finSets {a b : ZFSet.{u}} (ha : a ∈ finSets N) (hb : b ∈ finSets N) :
    a ∪ b ∈ finSets N := by
  obtain ⟨h₁, h₂⟩ := mem_finSets.mp ha
  obtain ⟨h₃, h₄⟩ := mem_finSets.mp hb
  exact mem_finSets.mpr ⟨fun _ hx ↦ (ZFSet.mem_union.mp hx).elim (@h₁ _) (@h₃ _),
    (h₂.union h₄).subset fun _ hx ↦ ZFSet.mem_union.mp hx⟩

section Transfer

variable {M : Set ZFSet.{u}} [TransitiveModel M] (h1 : aleph1In N = aleph1In M)

include h1

theorem codes_congr : codes N = codes M :=
  ZFSet.ext fun _ ↦ by rw [mem_codes, mem_codes, h1]

theorem finSets_congr : finSets N = finSets M :=
  ZFSet.ext fun _ ↦ by rw [mem_finSets, mem_finSets, h1]

theorem miss_congr : Miss N T c F ↔ Miss M T c F := by
  unfold Miss Cov
  rw [h1]

theorem unbdd_congr : Unbdd N T Y ↔ Unbdd M T Y := by
  unfold Unbdd
  simp only [codes_congr h1, miss_congr h1]

theorem narrow_congr : Narrow w N Y ↔ Narrow w M Y := by
  unfold Narrow
  rw [h1]

theorem hasLimits_congr : HasLimits N T Y ↔ HasLimits M T Y := by
  unfold HasLimits
  rw [h1]

end Transfer

theorem Cov.mono {c c' x : ZFSet.{u}} (h : Cov N T c x) (hc : c ⊆ c') : Cov N T c' x := by
  obtain ⟨a, ha, n, hn, hp, hx⟩ := h
  exact ⟨a, ha, n, hn, hc hp, hx⟩

/-- Finitely many sets of a system are bounded. -/
theorem exists_bound_cov (hle : ∀ a ∈ aleph1In N, ∀ n ∈ ZFSet.omega.{u}, ∀ b,
    Nb T a n b → b = a ∨ b ∈ a) (hc : c ∈ codes N) :
    ∃ β ∈ aleph1In N, ∀ x, Cov N T c x → x ∈ β := by
  classical
  have ho := isOrdinal_aleph1In (M := N)
  obtain ⟨hcs, hcf⟩ := mem_codes.mp hc
  have hf : {a | ∃ n, ZFSet.pair a n ∈ c}.Finite := by
    refine (hcf.image fun p ↦ if h : ∃ a n, p = ZFSet.pair a n then h.choose else ∅).subset ?_
    rintro a ⟨n, hn⟩
    refine ⟨_, hn, ?_⟩
    have h : ∃ a' n', ZFSet.pair a n = ZFSet.pair a' n' := ⟨a, n, rfl⟩
    dsimp only
    rw [dite_eq_left h]
    obtain ⟨n', hn'⟩ := h.choose_spec
    exact (ZFSet.pair_inj.mp hn').1.symm
  obtain ⟨β, hβ, h⟩ := exists_aleph1In_above_finite (M := N) hf fun a ⟨n, hn⟩ ↦
    (ZFSet.pair_mem_prod.mp (hcs hn)).1
  refine ⟨β, hβ, fun x ⟨a, ha, n, hn, han, hx⟩ ↦ ?_⟩
  rcases hle a ha n hn x hx with rfl | hxa
  exacts [h _ ⟨n, han⟩, (ho.mem hβ).isTransitive.mem_trans hxa (h _ ⟨n, han⟩)]

/-- A system with hits is dense. -/
theorem IsHitIn.isDenseIn (hw1 : 1 ≤ w) (h : IsHitIn w N T)
    (hle : ∀ a ∈ aleph1In N, ∀ n ∈ ZFSet.omega.{u}, ∀ b,
    Nb T a n b → b = a ∨ b ∈ a) : IsDenseIn N T := by
  intro Y hY hYs hYc
  have hw := aleph1In_mem (M := N)
  have hS {F : ZFSet.{u}} : F ∈ ZFSet.sep (fun F ↦ ∃ y ∈ Y, F = {y}) (finSets N) ↔
      ∃ y ∈ Y, F = {y} := by
    refine ZFSet.mem_sep.trans (and_iff_right_of_imp ?_)
    rintro ⟨y, hy, rfl⟩
    refine mem_finSets.mpr ⟨fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hYs hy, ?_⟩
    simp
  have hd : Definable1 N fun F ↦ ∃ y ∈ Y, F = {y} :=
    ((PureDelta0.bex.{u} 1 ((PureDelta0.mem 0 1).and (PureDelta0.ball 1
      (PureDelta0.eq 0 1)))).toDefinable1 (M := N) [Y] (by simp [hY])).of_iff fun ρ _ ↦ by
        refine exists_congr fun y ↦ and_congr_right fun _ ↦ ?_
        change (y ∈ ρ 0 ∧ ∀ x ∈ ρ 0, x = y) ↔ ρ 0 = {y}
        rw [ZFSet.ext_iff]
        simp only [ZFSet.mem_singleton]
        exact ⟨fun h x ↦ ⟨h.2 x, fun hx ↦ hx ▸ h.1⟩, fun h ↦ ⟨(h y).mpr rfl, fun x ↦ (h x).mp⟩⟩
  obtain ⟨β, hβ, hl⟩ := h _ (sep_mem_of_definable hd finSets_mem) ZFSet.sep_subset
    (.inr ⟨1, by simpa using hw1, fun F hF ↦ by
      obtain ⟨y, -, rfl⟩ := hS.mp hF
      simp⟩) fun c hc ↦ by
        obtain ⟨β, hβ, hb⟩ := exists_bound_cov hle hc
        obtain ⟨y, hy, hβy⟩ := unbounded_of_uncountable_aleph1 hY hYs hYc β hβ
        exact ⟨_, hS.mpr ⟨y, hy, rfl⟩, fun x hx hcx ↦ ZFSet.mem_asymm hβy
          (hb y (ZFSet.mem_singleton.mp hx ▸ hcx))⟩
  refine ⟨β, hβ, fun a ha hβa n hn ↦ ?_⟩
  obtain ⟨F, hF, hFa⟩ := hl a ha hβa n hn
  obtain ⟨y, hy, rfl⟩ := hS.mp hF
  exact ⟨y, hy, hFa y (ZFSet.mem_singleton.mpr rfl)⟩

/-- A system with hits in a larger model with the same `ω₁` is a dense system there. -/
theorem IsDenseSystemIn.mono_hit (hw1 : 1 ≤ w) {M : Set ZFSet.{u}} [TransitiveModel M]
    (h : IsDenseSystemIn M T) (hMN : M ⊆ N) (h1 : aleph1In N = aleph1In M) (hf : IsHitIn w N T) :
    IsDenseSystemIn N T :=
  h.mono hMN h1 (hf.isDenseIn hw1 fun _ _ _ hn _ hb ↦ h.nb_le hn hb)

/-- A full system is dense. -/
theorem IsFullIn.isDenseIn (h : IsFullIn N T) (hle : ∀ a ∈ aleph1In N, ∀ n ∈ ZFSet.omega.{u}, ∀ b,
    Nb T a n b → b = a ∨ b ∈ a) : IsDenseIn N T :=
  (isHitIn_top.mpr h).isDenseIn le_top hle

/-- A full system in a larger model with the same `ω₁` is a dense system there. -/
theorem IsDenseSystemIn.mono_full {M : Set ZFSet.{u}} [TransitiveModel M]
    (h : IsDenseSystemIn M T) (hMN : M ⊆ N) (h1 : aleph1In N = aleph1In M) (hf : IsFullIn N T) :
    IsDenseSystemIn N T :=
  h.mono_hit le_top hMN h1 (isHitIn_top.mpr hf)

/-- **Reflection for families.** If all late points are limits of a family in a countable
elementary submodel, then points from the height of the submodel on are limits of its members in
the submodel. -/
theorem IsDenseSystemIn.reflect_family (h : IsDenseSystemIn N T) (hK : Model N θ K) (hT : T ∈ K)
    (hY : Y ∈ K) (hl : HasLimits N T Y) {a n : ZFSet.{u}} (ha : a ∈ aleph1In N)
    (haK : a ∉ Model.height N K) (hn : n ∈ ZFSet.omega.{u}) : ∃ F ∈ Y, F ∈ K ∧ Near T a n F := by
  have hWK := hK.aleph1 hT
  have hwK := hK.omega_mem hT
  obtain ⟨β, hβK, hβ, hl⟩ := hK.witness hWK (P := fun β ↦ ∀ a ∈ aleph1In N, β ∈ a →
      ∀ n ∈ ZFSet.omega.{u}, ∃ F ∈ Y, Near T a n F)
    (.ball 1 ((PureDelta0.mem 1 0).imp (.ball 4 (.bex 6 (delta0_near 5 2 1 0)))))
    [aleph1In N, T, ZFSet.omega, Y] (by simp [hWK, hY, hT, hwK]) (fun _ _ ↦ Iff.rfl) hl
  have hWo := isOrdinal_aleph1In (M := N)
  let Z := ZFSet.sep (fun x ↦ β ∈ x) (aleph1In N)
  have hZ : Z ∈ K := hK.sep hWK (PureDelta0.mem 1 0) [β] (by simp [hβK]) fun _ _ ↦ Iff.rfl
  have hs {c : ZFSet.{u}} (hc : c ∈ aleph1In N) : insert c c ∈ aleph1In N :=
    isLimitOrdinal_aleph1In.2.2 c hc
  have hZc : ¬ IsCountableIn N Z := not_isCountableIn_of_unbounded (hK.trans hZ) ZFSet.sep_subset
    fun b hb ↦ by
      rcases (hWo.mem hb).mem_trichotomous (hWo.mem hβ) with h' | h' | h'
      · exact ⟨_, ZFSet.mem_sep.mpr ⟨hs hβ, ZFSet.mem_insert _ _⟩, ZFSet.mem_insert_of_mem _ h'⟩
      · exact ⟨_, ZFSet.mem_sep.mpr ⟨hs hβ, ZFSet.mem_insert _ _⟩, h' ▸ ZFSet.mem_insert _ _⟩
      · exact ⟨_, ZFSet.mem_sep.mpr ⟨hs hb, ZFSet.mem_insert_of_mem _ h'⟩, ZFSet.mem_insert _ _⟩
  obtain ⟨b, hb, hbK, hab⟩ := h.reflect hK hT hZ ZFSet.sep_subset hZc ha haK hn
  obtain ⟨hb, hβb⟩ := ZFSet.mem_sep.mp hb
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨m, hm⟩ := h.exists_nb_subset hab
  have hmK : zfNat m ∈ K := hK.countable_subset hwK isCountableIn_omega (zfNat_mem_omega m)
  obtain ⟨F, hFK, hF, hbF⟩ := hK.witness hY (delta0_near 1 2 3 0) [T, b, zfNat m]
    (by simp [hT, hbK, hmK]) (fun _ _ ↦ Iff.rfl) (hl b hb hβb _ (zfNat_mem_omega m))
  exact ⟨F, hF, hFK, fun x hx ↦ hm x (hbF x hx)⟩

/-- A system with hits is countably compact. -/
theorem IsDenseSystemIn.isCompactIn_of_hit (hw1 : 1 ≤ w) (h : IsDenseSystemIn N T)
    (hf : IsHitIn w N T) : IsCompactIn N T := by
  intro f hfN hff
  have hW := aleph1In_mem (M := N)
  have hw := omega_mem (M := N)
  have hi := isFunction_of_isFunc hff
  have hp (i : ℕ) : ZFSet.pair (zfNat i) (apply f (zfNat i)) ∈ f :=
    pair_apply_mem hi ((dom_eq_of_isFunc hff).symm ▸ zfNat_mem_omega i)
  have hv (i : ℕ) : apply f (zfNat i) ∈ aleph1In N := apply_mem_codomain hff (zfNat_mem_omega i)
  suffices ∃ x ∈ aleph1In N, ∀ n k : ℕ, ∃ i > k, Nb T x (zfNat n) (apply f (zfNat i)) by
    obtain ⟨x, hx, h⟩ := this
    refine ⟨x, hx, fun n hn k hk ↦ ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨i, hki, h⟩ := h n k
    exact ⟨_, zfNat_mem_omega i, zfNat_mem_iff.mpr hki, _, hp i, h⟩
  by_cases hc : ∃ c ∈ codes N, ∀ k, ∃ i > k, Cov N T c (apply f (zfNat i))
  · obtain ⟨c, hc, hk⟩ := hc
    by_contra! hno
    obtain ⟨hKW, hK⟩ := h.cpt_cov (mem_codes.mp hc).2
    choose! n k hnk using hno
    obtain ⟨Z, hZ, hZf, hcov⟩ := hK n
    obtain ⟨m, hm⟩ := (hZf.image k).bddAbove
    obtain ⟨i, hi, hci⟩ := hk m
    obtain ⟨z, hz, hzi⟩ := hcov _ hci
    exact hnk z (hKW z (hZ hz)) i ((hm ⟨z, hz, rfl⟩).trans_lt hi) hzi
  push Not at hc
  have hr : IsCountableIn N (ran f) := isCountableIn_of_hasInjectionIn (ran_mem hfN) hw
    (hasInjectionIn_ran_of_func hw hfN hff) isCountableIn_omega
  have hrs : ran f ⊆ aleph1In N := fun b hb ↦ by
    obtain ⟨i, hi⟩ := mem_ran.mp hb
    exact (ZFSet.pair_mem_prod.mp (hff.1 hi)).2
  obtain ⟨γ, hγ, hγr⟩ := exists_bound_of_isCountableIn_aleph1 (ran_mem hfN) hrs hr
  let Y := ZFSet.sep (fun F ↦ ∃ y ∈ ran f, y ∈ F ∧ ∀ x ∈ F, x = y) (finSets N)
  have hY : Y ∈ N := sep_mem_of_definable (((PureDelta0.bex_ran.{u} 1 ((PureDelta0.mem 0 1).and
    (PureDelta0.ball 1 (PureDelta0.eq 0 1)))).toDefinable1 (M := N) [f] (by
      simp [hfN])).of_iff fun _ _ ↦ Iff.rfl) finSets_mem
  obtain ⟨β, hβ, hl⟩ := hf Y hY ZFSet.sep_subset (.inr ⟨1, by simpa using hw1, fun F hF ↦ by
    obtain ⟨-, y, -, -, h⟩ := ZFSet.mem_sep.mp hF
    exact_mod_cast Set.encard_le_one_iff.mpr fun a b ha hb ↦ (h a ha).trans (h b hb).symm⟩)
    fun c hcc ↦ by
      obtain ⟨k, hk⟩ := hc c hcc
      refine ⟨{apply f (zfNat (k + 1))}, ZFSet.mem_sep.mpr ⟨mem_finSets.mpr
        ⟨fun x hx ↦ ?_, by simp⟩, _, mem_ran.mpr ⟨_, hp (k + 1)⟩, ZFSet.mem_singleton.mpr rfl,
          fun x hx ↦ ZFSet.mem_singleton.mp hx⟩, fun x hx ↦ ?_⟩
      · exact ZFSet.mem_singleton.mp hx ▸ hv _
      · exact ZFSet.mem_singleton.mp hx ▸ hk _ (Nat.lt_succ_self k)
  obtain ⟨x, hx, hlt⟩ := exists_aleph1In_above_finite (M := N) (S :=
    {β, γ}) (by simp) (by simp [hβ, hγ])
  have hxr (i : ℕ) : x ≠ apply f (zfNat i) := fun he ↦
    ZFSet.mem_asymm (hlt γ (by simp)) (he ▸ hγr _ (mem_ran.mpr ⟨_, hp i⟩))
  choose s hs using fun i ↦ h.nb_separate hx (hv i) (hxr i)
  refine ⟨x, hx, fun n k ↦ ?_⟩
  let m := max n ((Finset.range (k + 1)).sup s)
  obtain ⟨F, hF, hFx⟩ := hl x hx (hlt β (by simp)) _ (zfNat_mem_omega m)
  obtain ⟨-, y, hy, hyF, -⟩ := ZFSet.mem_sep.mp hF
  obtain ⟨i, hiy⟩ := mem_ran.mp hy
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hff.1 hiy)).1
  obtain rfl := hi.2 _ _ _ (hp i) hiy
  have hxm := hFx _ hyF
  refine ⟨i, not_le.mp fun hik ↦ hs i (apply f (zfNat i)) (h.nb_anti (le_trans (Finset.le_sup
    (f := s) (Finset.mem_range.mpr (Nat.lt_succ_of_le hik))) (le_max_right _ _)) hxm)
      (h.2.1 _ (hv i) _ (zfNat_mem_omega _)), h.nb_anti (le_max_left _ _) hxm⟩

/-- A full system is countably compact. -/
theorem IsDenseSystemIn.isCompactIn (h : IsDenseSystemIn N T) (hf : IsFullIn N T) :
    IsCompactIn N T :=
  h.isCompactIn_of_hit le_top (isHitIn_top.mpr hf)

end TopologyByExample.Forcing.SubOstaszewski
