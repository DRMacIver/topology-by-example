/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Ambient.Ordinals
public import TopologyByExample.Forcing.SplittingCompacta.Internal
public import TopologyByExample.Theorems.SplittingCompacta.Supports
import TopologyByExample.Forcing.Ambient.Tree

/-!
# Splitting reals with supports in the universe

In the universe of all sets the internal statement is the statement about types. Countable
ordinals, indices and natural numbers are coded by sets, and subsets and functions by the sets of
the codes.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.SplittingCompacta

open TransitiveModel Set Cardinal OrdinalCombinatorics TopologyByExample.SplittingCompacta

/-- The universe as a transitive model. -/
abbrev U : Set ZFSet.{0} := Set.univ

/-! ### Codes of subsets and functions -/

section Codes

variable {α β : Type} {g : α → ZFSet.{0}} {h : β → ZFSet.{0}}

/-- The set of the codes `g a` of the members `a` of `A`. -/
def enc (g : α → ZFSet.{0}) (A : Set α) : ZFSet.{0} := ZFSet.range fun a : A ↦ g a

theorem mem_enc {A : Set α} {x : ZFSet.{0}} : x ∈ enc g A ↔ ∃ a ∈ A, g a = x :=
  ZFSet.mem_range.trans ⟨fun ⟨a, h⟩ ↦ ⟨a, a.property, h⟩, fun ⟨a, ha, h⟩ ↦ ⟨⟨a, ha⟩, h⟩⟩

theorem code_mem_enc (hg : Function.Injective g) {A : Set α} {a : α} :
    g a ∈ enc g A ↔ a ∈ A :=
  mem_enc.trans ⟨fun ⟨_, hb, h⟩ ↦ hg h ▸ hb, fun h ↦ ⟨a, h, rfl⟩⟩

theorem enc_read {B : ZFSet.{0}} (hB : ∀ x ∈ B, ∃ a, g a = x) :
    enc g {a | g a ∈ B} = B := by
  ext x
  refine mem_enc.trans ⟨?_, fun hx ↦ ?_⟩
  · rintro ⟨a, ha, rfl⟩
    exact ha
  · obtain ⟨a, rfl⟩ := hB x hx
    exact ⟨a, hx, rfl⟩

theorem enc_injective (hg : Function.Injective g) : Function.Injective (enc g) := by
  intro A B hAB
  ext a
  rw [← code_mem_enc hg, hAB, code_mem_enc hg]

theorem countable_enc (hg : Function.Injective g) {A : Set α} :
    IsCountableIn U (enc g A) ↔ A.Countable := by
  rw [isCountableIn_univ_iff, card_le_aleph0_iff_countable]
  have he : (enc g A : Set ZFSet.{0}) = g '' A := Set.ext fun x ↦ mem_enc
  rw [he]
  exact ⟨fun h ↦ countable_of_injective_of_countable_image hg.injOn h, fun h ↦ h.image _⟩

/-- The graph of `f` in terms of the codes `g` and `h`. -/
def graphCode (g : α → ZFSet.{0}) (h : β → ZFSet.{0}) (f : α → β) : ZFSet.{0} :=
  ZFSet.range fun a ↦ ZFSet.pair (g a) (h (f a))

theorem mem_graphCode (hg : Function.Injective g) (hh : Function.Injective h) {f : α → β}
    {a : α} {b : β} : ZFSet.pair (g a) (h b) ∈ graphCode g h f ↔ f a = b := by
  refine ZFSet.mem_range.trans ⟨fun ⟨c, hc⟩ ↦ ?_, fun hf ↦ ⟨a, by rw [hf]⟩⟩
  obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp hc
  exact hg h₁ ▸ hh h₂

theorem isFunc_graphCode {A B : ZFSet.{0}} (hg : Function.Injective g)
    (hA : ∀ x, x ∈ A ↔ ∃ a, g a = x) (hB : ∀ x, x ∈ B ↔ ∃ b, h b = x) (f : α → β) :
    ZFSet.IsFunc A B (graphCode g h f) := by
  refine ⟨fun z hz ↦ ?_, fun x hx ↦ ?_⟩
  · obtain ⟨a, rfl⟩ := ZFSet.mem_range.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨(hA _).mpr ⟨a, rfl⟩, (hB _).mpr ⟨_, rfl⟩⟩
  · obtain ⟨a, rfl⟩ := (hA x).mp hx
    refine ⟨h (f a), ZFSet.mem_range.mpr ⟨a, rfl⟩, fun y hy ↦ ?_⟩
    obtain ⟨c, hc⟩ := ZFSet.mem_range.mp hy
    obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp hc
    rw [← h₂, hg h₁]

theorem read_func {A B F : ZFSet.{0}} (hh : Function.Injective h)
    (hA : ∀ x, x ∈ A ↔ ∃ a, g a = x) (hB : ∀ x, x ∈ B ↔ ∃ b, h b = x) (hF : ZFSet.IsFunc A B F) :
    ∃ f : α → β, ∀ a b, ZFSet.pair (g a) (h b) ∈ F ↔ f a = b := by
  have key (a : α) : ∃ b, ZFSet.pair (g a) (h b) ∈ F := by
    obtain ⟨y, hy, -⟩ := hF.2 (g a) ((hA _).mpr ⟨a, rfl⟩)
    obtain ⟨b, rfl⟩ := (hB y).mp (ZFSet.pair_mem_prod.mp (hF.1 hy)).2
    exact ⟨b, hy⟩
  choose f hf using key
  refine ⟨f, fun a b ↦ ⟨fun hb ↦ ?_, fun hb ↦ hb ▸ hf a⟩⟩
  exact hh ((hF.2 (g a) ((hA _).mpr ⟨a, rfl⟩)).unique (hf a) hb)

/-- A set coded by a type has at least `𝔠` members if and only if the type has. -/
private theorem continuum_iff {κ : ZFSet.{0}} (hg : Function.Injective g)
    (hκ : ∀ x, x ∈ κ ↔ ∃ a, g a = x) :
    HasInjectionIn U (powersetIn U ZFSet.omega) κ ↔ ∃ f : Set ℕ → α, Function.Injective f := by
  have hp : powersetIn U ZFSet.omega = ZFSet.powerset ZFSet.omega.{0} := by
    ext x
    rw [mem_powersetIn_univ, ZFSet.mem_powerset]
  have hc : ZFSet.card κ = #α := by
    have e : α ≃ {x // x ∈ κ} := Equiv.ofBijective (fun a ↦ ⟨g a, (hκ _).mpr ⟨a, rfl⟩⟩)
      ⟨fun a b h ↦ hg (congrArg Subtype.val h), fun ⟨x, hx⟩ ↦
        let ⟨a, ha⟩ := (hκ x).mp hx
        ⟨a, Subtype.ext ha⟩⟩
    have h₁ := mk_congr_lift.{0, 1} e
    have h₂ : #{x // x ∈ κ} = lift.{1, 0} (ZFSet.card κ) := ZFSet.cardinalMk_coe_sort
    rw [h₂] at h₁
    exact (lift_injective.{1, 0} (h₁.trans (lift_uzero _))).symm
  rw [hp, hasInjectionIn_univ_iff, card_powerset_omega, hc]
  have hs : #(Set ℕ) = 𝔠 := by rw [mk_set, mk_nat, two_power_aleph0]
  rw [← hs, le_def]
  exact ⟨fun ⟨f⟩ ↦ ⟨f, f.injective⟩, fun ⟨f, hf⟩ ↦ ⟨⟨f, hf⟩⟩⟩

end Codes

/-! ### Countable ordinals -/

/-- The ordinal of the universe with the number `a`. -/
def val (a : OmegaOne) : ZFSet.{0} := (toZFSetOrderIso _ a).val

theorem mem_aleph1 (x : ZFSet.{0}) : x ∈ aleph1In U ↔ ∃ a : OmegaOne, val a = x := by
  have he : aleph1In U = (Ordinal.omega (((0 : ℕ) : Ordinal.{0}) + 1)).toZFSet := by
    rw [aleph1In_univ, Nat.cast_zero, zero_add]
  rw [he]
  refine ⟨fun hx ↦ exists_toZFSetOrderIso_eq hx, ?_⟩
  rintro ⟨a, rfl⟩
  exact (toZFSetOrderIso _ a).property

theorem val_mem (a : OmegaOne) : val a ∈ aleph1In U := (mem_aleph1 _).mpr ⟨a, rfl⟩

theorem val_mem_val {a b : OmegaOne} : val a ∈ val b ↔ a < b := toZFSetOrderIso_mem_iff

theorem val_injective : Function.Injective val := fun _ _ h ↦ toZFSetOrderIso_injective h

theorem mem_val {x : ZFSet.{0}} {a : OmegaOne} : x ∈ val a ↔ ∃ b < a, val b = x := by
  refine ⟨fun hx ↦ ?_, fun ⟨b, hb, h⟩ ↦ h ▸ val_mem_val.mpr hb⟩
  obtain ⟨b, rfl⟩ := (mem_aleph1 x).mp
    (isOrdinal_aleph1In.isTransitive _ ((mem_aleph1 _).mpr ⟨a, rfl⟩) hx)
  exact ⟨b, val_mem_val.mp hx, rfl⟩

theorem val_num (n : ℕ) : val (num n) = zfNat n := by
  rw [val, coe_toZFSetOrderIso, num, zfNat_eq_toZFSet, OrderIso.symm_apply_apply]

/-- The code of a pair of countable ordinals. -/
def pr (p : OmegaOne × OmegaOne) : ZFSet.{0} := ZFSet.pair (val p.1) (val p.2)

theorem pr_injective : Function.Injective pr := fun _ _ h ↦
  Prod.ext (val_injective (ZFSet.pair_inj.mp h).1) (val_injective (ZFSet.pair_inj.mp h).2)

theorem pair_mem_enc {E : Set (OmegaOne × OmegaOne)} {u v : OmegaOne} :
    ZFSet.pair (val u) (val v) ∈ enc pr E ↔ (u, v) ∈ E :=
  code_mem_enc (g := pr) pr_injective (a := (u, v))

private theorem isRel_iff {E : ZFSet.{0}} : IsRel (aleph1In U) E ↔ ∀ z ∈ E, ∃ p, pr p = z := by
  refine forall₂_congr fun z _ ↦ ⟨?_, ?_⟩
  · rintro ⟨x, hx, y, hy, rfl⟩
    obtain ⟨a, rfl⟩ := (mem_aleph1 x).mp hx
    obtain ⟨b, rfl⟩ := (mem_aleph1 y).mp hy
    exact ⟨(a, b), rfl⟩
  · rintro ⟨p, rfl⟩
    exact ⟨_, (mem_aleph1 _).mpr ⟨_, rfl⟩, _, (mem_aleph1 _).mpr ⟨_, rfl⟩, rfl⟩

private theorem isRel_enc (E : Set (OmegaOne × OmegaOne)) : IsRel (aleph1In U) (enc pr E) :=
  isRel_iff.mpr fun _ hz ↦ let ⟨p, _, h⟩ := mem_enc.mp hz; ⟨p, h⟩

/-! ### Splitting -/

private theorem infinite_iff {P : ZFSet.{0} → Prop} {A : Set ℕ} (h : ∀ n, P (zfNat n) ↔ n ∈ A) :
    (∀ m ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, m ∈ n ∧ P n) ↔ A.Infinite := by
  constructor
  · refine fun hP ↦ infinite_of_forall_exists_gt fun m ↦ ?_
    obtain ⟨n, hn, hmn, hnP⟩ := hP _ (zfNat_mem_omega m)
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨n, (h n).mp hnP, zfNat_mem_iff.mp hmn⟩
  · intro hA m hm
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨n, hn, hmn⟩ := hA.exists_gt m
    exact ⟨_, zfNat_mem_omega n, zfNat_mem_iff.mpr hmn, (h n).mpr hn⟩

private theorem diffAt_iff {X L Y : Set (OmegaOne × OmegaOne)} {j γ δ : OmegaOne} {n : ℕ} :
    DiffAt (enc pr X) (enc pr L) (enc pr Y) (val j) (val γ) (val δ) (zfNat n) ↔
      n ∈ firstDiffs X L Y j γ δ := by
  constructor
  · rintro ⟨d, hd', hL, k, hk', hne, hb⟩
    obtain ⟨d, hd, rfl⟩ := mem_val.mp hd'
    obtain ⟨k, hk, rfl⟩ := mem_val.mp hk'
    rw [← val_num, pair_mem_enc] at hL
    rw [pair_mem_enc, pair_mem_enc] at hne
    refine ⟨d, hd, hL, k, hk, hne, fun b hbd ↦ ?_⟩
    have := hb _ (val_mem_val.mpr hbd)
    rwa [pair_mem_enc, pair_mem_enc] at this
  · rintro ⟨d, hd, hL, k, hk, hne, hb⟩
    refine ⟨_, val_mem_val.mpr hd, ?_, _, val_mem_val.mpr hk, ?_, fun b hbd' ↦ ?_⟩
    · rwa [← val_num, pair_mem_enc]
    · rwa [pair_mem_enc, pair_mem_enc]
    · obtain ⟨b, hbd, rfl⟩ := mem_val.mp hbd'
      rw [pair_mem_enc, pair_mem_enc]
      exact hb b hbd

private theorem splitsAt_iff {r i : ZFSet.{0}} {R : Set ℕ}
    (hr : ∀ n, ZFSet.pair i (zfNat n) ∈ r ↔ n ∈ R) {X L Y : Set (OmegaOne × OmegaOne)}
    {j γ δ : OmegaOne} :
    SplitsAt ZFSet.omega r i (enc pr X) (enc pr L) (enc pr Y) (val j) (val γ) (val δ) ↔
      ((firstDiffs X L Y j γ δ).Infinite → SplitsSet R (firstDiffs X L Y j γ δ)) := by
  refine imp_congr (infinite_iff fun _ ↦ diffAt_iff) ?_
  refine (forall₂_congr fun _ _ ↦ Iff.rfl).trans (forall₂_and.trans (and_congr ?_ ?_))
  · exact infinite_iff (P := fun n ↦ DiffAt _ _ _ _ _ _ n ∧ ZFSet.pair i n ∈ r) fun n ↦
      and_congr diffAt_iff (hr n)
  · exact infinite_iff (P := fun n ↦ DiffAt _ _ _ _ _ _ n ∧ ZFSet.pair i n ∉ r) fun n ↦
      and_congr diffAt_iff (hr n).not

/-! ### The equivalence -/

/-- Interpret a support relation on sets using the chosen indexing type. -/
theorem HasSupportsIn.read {I : Type} {e : I → ZFSet.{0}} {κ r N : ZFSet.{0}}
    (he : Function.Injective e) (hκ : ∀ x, x ∈ κ ↔ ∃ i, e i = x)
    (h : HasSupportsIn U ZFSet.omega (aleph1In U) κ r N) :
    HasSupports (fun i ↦ {n | ZFSet.pair (e i) (zfNat n) ∈ r})
      (fun A E ↦ ZFSet.pair (enc e A) (enc pr E) ∈ N) := by
  obtain ⟨hs, hsp, hq⟩ := h
  refine ⟨?_, ?_, ?_⟩
  · intro E hE
    obtain ⟨A, -, hA, hAc, hN⟩ :=
      hs _ (mem_univ _) (isRel_enc E) ((countable_enc pr_injective).mpr hE)
    have hr := enc_read (g := e) fun x hx ↦ (hκ x).mp (hA hx)
    rw [← hr] at hAc hN
    exact ⟨_, (countable_enc he).mp hAc, hN⟩
  · intro A B C X L Y hA hB hC i hiA hiB hiC j γ δ
    refine (splitsAt_iff fun n ↦ Iff.rfl).mp (hsp _ (mem_univ _) _ (mem_univ _) _ (mem_univ _)
      _ (mem_univ _) _ (mem_univ _) _ (mem_univ _) hA hB hC (e i) ((hκ _).mpr ⟨i, rfl⟩) ?_ ?_ ?_
      _ ((mem_aleph1 _).mpr ⟨j, rfl⟩) _ ((mem_aleph1 _).mpr ⟨γ, rfl⟩)
      _ ((mem_aleph1 _).mpr ⟨δ, rfl⟩))
    all_goals rwa [code_mem_enc he]
  · intro Z
    obtain ⟨a, -, ha, hq⟩ := hq _ (mem_univ _) (isRel_enc Z)
    obtain ⟨a, haf⟩ := read_func he mem_aleph1 hκ ha
    refine ⟨a, fun f ↦ ?_⟩
    obtain ⟨δ, hδ, ⟨ξ, hξ'⟩, hf, A, -, E, -, hN, hE, hA, hEZ⟩ :=
      hq _ (mem_univ _) (isFunc_graphCode val_injective mem_aleph1 mem_aleph1 f)
    obtain ⟨δ, rfl⟩ := (mem_aleph1 δ).mp hδ
    obtain ⟨ξ, hξ, -⟩ := mem_val.mp hξ'
    have hAκ (x) (hx : x ∈ A) : ∃ i, e i = x := by
      obtain ⟨ξ, -, h⟩ := hA x hx
      exact (hκ x).mp (ZFSet.pair_mem_prod.mp (ha.1 h)).2
    rw [← enc_read hAκ, ← enc_read (isRel_iff.mp hE)] at hN
    refine ⟨δ, ⟨ξ, hξ⟩, fun ξ hξ ↦ val_mem_val.mp (hf _ (val_mem_val.mpr hξ) _
      ((mem_aleph1 _).mpr ⟨_, rfl⟩) ((mem_graphCode val_injective val_injective).mpr rfl)),
      _, _, hN, fun i hi ↦ ?_, fun u hu v hv ↦ ?_⟩
    · obtain ⟨ξ, hξ', h⟩ := hA _ hi
      obtain ⟨ξ, hξ, rfl⟩ := mem_val.mp hξ'
      exact ⟨ξ, hξ, (haf _ _).mp h⟩
    · exact (hEZ _ (val_mem_val.mpr hu) _ (val_mem_val.mpr hv)).trans pair_mem_enc

/-- Code a family of reals and its support relation as sets. -/
theorem HasSupportsIn.encode {I : Type} {e : I → ZFSet.{0}} {κ : ZFSet.{0}}
    (he : Function.Injective e) (hκ : ∀ x, x ∈ κ ↔ ∃ i, e i = x)
    {r : I → Set ℕ} {N : Set I → Set (OmegaOne × OmegaOne) → Prop} (h : HasSupports r N) :
    ∃ r' N', HasSupportsIn U ZFSet.omega (aleph1In U) κ r' N' ∧
      (∀ i n, ZFSet.pair (e i) (zfNat n) ∈ r' ↔ n ∈ r i) ∧
      ∀ x y, ZFSet.pair x y ∈ N' → ∃ A E, N A E ∧ enc e A = x ∧ enc pr E = y := by
  obtain ⟨hs, hsp, hq⟩ := h
  let r' := enc (fun p : I × ℕ ↦ ZFSet.pair (e p.1) (zfNat p.2)) {p | p.2 ∈ r p.1}
  have hr (i : I) (n : ℕ) : ZFSet.pair (e i) (zfNat n) ∈ r' ↔ n ∈ r i :=
    code_mem_enc (g := fun p : I × ℕ ↦ ZFSet.pair (e p.1) (zfNat p.2)) (fun p q h ↦
      Prod.ext (he (ZFSet.pair_inj.mp h).1) (zfNat_injective (ZFSet.pair_inj.mp h).2)) (a := (i, n))
  let c (p : Set I × Set (OmegaOne × OmegaOne)) := ZFSet.pair (enc e p.1) (enc pr p.2)
  let N' := enc c {p | N p.1 p.2}
  have hN' {A E} (h : N A E) : ZFSet.pair (enc e A) (enc pr E) ∈ N' := mem_enc.mpr ⟨(A, E), h, rfl⟩
  have hread {x y} (h : ZFSet.pair x y ∈ N') : ∃ A E, N A E ∧ enc e A = x ∧ enc pr E = y := by
    obtain ⟨⟨A, E⟩, h, hp⟩ := mem_enc.mp h
    exact ⟨A, E, h, ZFSet.pair_inj.mp hp⟩
  refine ⟨r', N', ⟨?_, ?_, ?_⟩, hr, fun _ _ h ↦ hread h⟩
  · intro E _ hE hEc
    rw [← enc_read (isRel_iff.mp hE)] at hEc ⊢
    obtain ⟨A, hA, hN⟩ := hs _ ((countable_enc pr_injective).mp hEc)
    refine ⟨_, mem_univ _, fun x hx ↦ ?_, (countable_enc he).mpr hA, hN' hN⟩
    obtain ⟨i, -, h⟩ := mem_enc.mp hx
    exact (hκ x).mpr ⟨i, h⟩
  · intro A _ B _ C _ X _ L _ Y _ hA' hB' hC' i hi hiA hiB hiC j hj γ hγ δ hδ
    obtain ⟨A, X, hA, rfl, rfl⟩ := hread hA'
    obtain ⟨B, L, hB, rfl, rfl⟩ := hread hB'
    obtain ⟨C, Y, hC, rfl, rfl⟩ := hread hC'
    obtain ⟨i, rfl⟩ := (hκ i).mp hi
    obtain ⟨j, rfl⟩ := (mem_aleph1 j).mp hj
    obtain ⟨γ, rfl⟩ := (mem_aleph1 γ).mp hγ
    obtain ⟨δ, rfl⟩ := (mem_aleph1 δ).mp hδ
    rw [code_mem_enc he] at hiA hiB hiC
    exact (splitsAt_iff (hr i)).mpr (hsp _ _ _ _ _ _ hA hB hC i hiA hiB hiC _ _ _)
  · intro Z _ hZ
    obtain ⟨a, ha⟩ := hq {p | pr p ∈ Z}
    refine ⟨graphCode val e a, mem_univ _, isFunc_graphCode val_injective mem_aleph1 hκ a,
      fun f _ hf ↦ ?_⟩
    obtain ⟨f, hff⟩ := read_func val_injective mem_aleph1 mem_aleph1 hf
    obtain ⟨δ, ⟨ξ, hξ⟩, hδ, A, E, hN, hA, hE⟩ := ha f
    refine ⟨val δ, (mem_aleph1 _).mpr ⟨δ, rfl⟩, ⟨_, val_mem_val.mpr hξ⟩, fun ξ hξ' η hη h ↦ ?_,
      _, mem_univ _, _, mem_univ _, hN' hN, isRel_enc E, fun i hi' ↦ ?_, fun u hu' v hv' ↦ ?_⟩
    · obtain ⟨ξ, hξ, rfl⟩ := mem_val.mp hξ'
      obtain ⟨η, rfl⟩ := (mem_aleph1 η).mp hη
      exact val_mem_val.mpr ((hff _ _).mp h ▸ hδ ξ hξ)
    · obtain ⟨i, hi, rfl⟩ := mem_enc.mp hi'
      obtain ⟨ξ, hξ, h⟩ := hA i hi
      exact ⟨_, val_mem_val.mpr hξ, (mem_graphCode val_injective he).mpr h⟩
    · obtain ⟨u, hu, rfl⟩ := mem_val.mp hu'
      obtain ⟨v, hv, rfl⟩ := mem_val.mp hv'
      exact pair_mem_enc.trans (hE u hu v hv)

private theorem of_internal (h : SupportedSplittingIn U) : SupportedSplitting := by
  obtain ⟨κ, -, r, -, N, -, hc, hs⟩ := h
  let I : Type := Shrink.{0} {x // x ∈ κ}
  let e (i : I) : ZFSet.{0} := ((equivShrink _).symm i).val
  have he : Function.Injective e := Subtype.val_injective.comp (equivShrink _).symm.injective
  have hκ (x) : x ∈ κ ↔ ∃ i, e i = x := by
    refine ⟨fun hx ↦ ⟨equivShrink _ ⟨x, hx⟩, ?_⟩, ?_⟩
    · simp only [e, Equiv.symm_apply_apply]
    · rintro ⟨i, rfl⟩
      exact ((equivShrink _).symm i).property
  exact ⟨I, _, _, (continuum_iff he hκ).mp hc, HasSupportsIn.read he hκ hs⟩

private theorem to_internal (h : SupportedSplitting) : SupportedSplittingIn U := by
  obtain ⟨I, r, N, hc, hs⟩ := h
  obtain ⟨t⟩ : Nonempty (I ≃ (#I).ord.ToType) := Cardinal.eq.mp (mk_ord_toType _).symm
  let e (i : I) : ZFSet.{0} := (toZFSetOrderIso _ (t i)).val
  have he : Function.Injective e := fun i j h ↦ t.injective (toZFSetOrderIso_injective h)
  let κ := ZFSet.range e
  have hκ (x) : x ∈ κ ↔ ∃ i, e i = x := ZFSet.mem_range
  obtain ⟨r', N', h, -⟩ := HasSupportsIn.encode he hκ hs
  exact ⟨κ, mem_univ _, r', mem_univ _, N', mem_univ _, (continuum_iff he hκ).mpr hc, h⟩

/-- In the universe the internal statement is the statement about types. -/
theorem supportedSplittingIn_univ :
    SupportedSplittingIn (Set.univ : Set ZFSet.{0}) ↔ SupportedSplitting :=
  ⟨of_internal, to_internal⟩

end TopologyByExample.Forcing.SplittingCompacta
