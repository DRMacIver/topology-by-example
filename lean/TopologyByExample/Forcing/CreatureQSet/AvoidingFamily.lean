/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureQSet.Avoiding
public import TopologyByExample.Forcing.CreatureQSet.Class
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PartitionForcing.SlalomStep
import Mathlib.Data.Set.Card.Arithmetic
import Mathlib.Order.Filter.Finite

/-!
# Families avoiding small slaloms under CH, and in extensions

Under CH there is a sequence of length `ω₁` of bounded functions, eventually different from each
other, which avoids all small slaloms. It is constructed by recursion, where the function with
index `α` avoids the first `α` slaloms and the previous functions. If an extension of the model
localizes functions, then the sequence still avoids small slaloms in the extension.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CreatureQSet

open TransitiveModel PartitionForcing ProperPreservation

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {x π σ : ZFSet.{u}}
  {s P : ℕ → ℕ}

/-- The set `x` codes a sequence of length `ω₁` of functions bounded by `P` which are eventually
different from each other. -/
structure IsFamily (V : Set ZFSet.{u}) [TransitiveModel V] (P : ℕ → ℕ) (x : ZFSet.{u}) : Prop where
  mem : x ∈ V
  sub : x ⊆ ZFSet.prod (aleph1In V) (ZFSet.prod ZFSet.omega ZFSet.omega)
  val : ∀ l ∈ aleph1In V, ∀ j : ℕ, ∃ a < P j, ∀ b,
    ZFSet.pair l (ZFSet.pair (zfNat j) b) ∈ x ↔ b = zfNat a
  diff : ∀ l ∈ aleph1In V, ∀ l' ∈ l, ∀ᶠ j : ℕ in Filter.atTop, ∀ a,
    ZFSet.pair l (ZFSet.pair (zfNat j) a) ∈ x → ZFSet.pair l' (ZFSet.pair (zfNat j) a) ∉ x

/-- The relation `S` is a slalom of width `σ`, in a form for the model. -/
private def Slimly (V : Set ZFSet.{u}) [TransitiveModel V] (σ S : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega.{u}, ∀ c ∈ ZFSet.omega.{u}, ZFSet.pair n c ∈ σ →
    ∃ y ∈ powersetIn V ZFSet.omega.{u}, (∀ a ∈ ZFSet.omega.{u}, a ∈ y ↔ ZFSet.pair n a ∈ S) ∧
      HasInjectionIn V y c

private theorem size_iff {y : ZFSet.{u}} (hy : y ∈ V) (k : ℕ) :
    HasInjectionIn V y (zfNat k) ↔ size y ≤ k := by
  rw [hasInjectionIn_iff_size hy (trans omega_mem (zfNat_mem_omega k))
    (size_zfNat k ▸ ENat.natCast_ne_top k), size_zfNat]

private theorem slimly_iff (hσ : Width V s σ) {S : ZFSet.{u}} (hS : S ∈ V)
    (hSs : S ⊆ ZFSet.prod ZFSet.omega ZFSet.omega) : Slimly V σ S ↔ Slim V ZFSet.omega s S := by
  have hω := omega_mem (M := V)
  have key (y : ZFSet.{u}) (n : ℕ)
      (h : ∀ a ∈ ZFSet.omega.{u}, a ∈ y ↔ ZFSet.pair (zfNat n) a ∈ S) (hy : y ⊆ ZFSet.omega) :
      size y = (slice S n).encard := by
    refine congrArg Set.encard (Set.ext fun a ↦ ?_)
    exact ⟨fun ha ↦ (h a (hy ha)).mp ha,
      fun ha ↦ (h a (ZFSet.pair_mem_prod.mp (hSs ha)).2).mpr ha⟩
  constructor
  · refine fun h ↦ ⟨hS, hSs, fun n ↦ ?_⟩
    obtain ⟨y, hy, hyS, hi⟩ := h _ (zfNat_mem_omega n) _ (zfNat_mem_omega (s n)) (hσ.val n)
    obtain ⟨hyV, hyω⟩ := (mem_powersetIn hω).mp hy
    exact key y n hyS hyω ▸ (size_iff hyV _).mp hi
  · intro h n hn c _ hc
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain rfl := hσ.eq hc
    let y := ZFSet.sep (fun a ↦ ZFSet.pair (zfNat n) a ∈ S) ZFSet.omega
    have hnV : zfNat n ∈ V := trans hω hn
    have hyV : y ∈ V := sep_mem_of_definable (by zfdef) hω
    have hyω : y ⊆ ZFSet.omega := fun _ h ↦ (ZFSet.mem_sep.mp h).1
    have hyS : ∀ a ∈ ZFSet.omega.{u}, a ∈ y ↔ ZFSet.pair (zfNat n) a ∈ S := fun a ha ↦
      ZFSet.mem_sep.trans (and_iff_right ha)
    exact ⟨y, (mem_powersetIn hω).mpr ⟨hyV, hyω⟩, hyS,
      (size_iff hyV _).mpr (key y n hyS hyω ▸ h.bound n)⟩

/-- The step of the recursion: the function `f` is bounded, and it avoids the slaloms with numbers
in `α` and the previous functions. -/
private def Step (T F φ π α r f : ZFSet.{u}) : Prop :=
  (∀ z ∈ f, ∀ j ∈ ZFSet.omega.{u}, ∀ a ∈ ZFSet.omega.{u}, z = ZFSet.pair j a →
    ∀ b ∈ ZFSet.omega.{u}, ZFSet.pair j b ∈ π → a ∈ b) ∧
  (∀ β ∈ α, ∀ S ∈ T, ZFSet.pair β S ∈ φ → ∃ m ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u}, m ⊆ j →
    ∀ a ∈ ZFSet.omega.{u}, ZFSet.pair j a ∈ f → ZFSet.pair j a ∉ S) ∧
  ∀ β ∈ α, ∀ g ∈ F, ZFSet.pair β g ∈ r → ∃ m ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u}, m ⊆ j →
    ∀ a ∈ ZFSet.omega.{u}, ZFSet.pair j a ∈ f → ZFSet.pair j a ∉ g

private theorem exists_step {T φ α r : ZFSet.{u}} (hπ : Width V P π) (hT : T ∈ V)
    (hTs : ∀ S ∈ T, Slim V ZFSet.omega s S) (hφ : φ ∈ V)
    (hφu : ∀ β ∈ α, ∀ S S', ZFSet.pair β S ∈ φ → ZFSet.pair β S' ∈ φ → S = S')
    (hP : ∀ j, (j + 1) * (s j + 1) < P j) (hα : α ∈ V) (hαc : IsCountableIn V α) (hr : r ∈ V)
    (hrf : ZFSet.IsFunc α (omegaFunsIn V) r) :
    ∃ f ∈ omegaFunsIn V, Step T (omegaFunsIn V) φ π α r f := by
  have hω := omega_mem (M := V)
  have hF := omegaFunsIn_mem (M := V)
  have hπV := hπ.mem
  obtain ⟨e, he, hef, hinj⟩ := hαc
  have hrn := isFunction_of_isFunc hrf
  let Bad (i j a : ZFSet.{u}) := ∃ β ∈ α, ZFSet.pair β i ∈ e ∧
    ((∃ S ∈ T, ZFSet.pair β S ∈ φ ∧ ZFSet.pair j a ∈ S) ∨
      ∃ g ∈ omegaFunsIn V, ZFSet.pair β g ∈ r ∧ ZFSet.pair j a ∈ g)
  have hbad : Definable3 V Bad := by unfold Bad; zfdef
  have hsize (i : ZFSet.{u}) (hi : i ∈ ZFSet.omega) (j : ℕ) :
      {a | Bad i (zfNat j) a}.encard ≤ (s j + 1 : ℕ) := by
    by_cases hex : ∃ β ∈ α, ZFSet.pair β i ∈ e
    · obtain ⟨β, hβ, hβi⟩ := hex
      have h₁ : {a | ∃ S ∈ T, ZFSet.pair β S ∈ φ ∧ ZFSet.pair (zfNat j) a ∈ S}.encard ≤ s j := by
        by_cases hS : ∃ S ∈ T, ZFSet.pair β S ∈ φ
        · obtain ⟨S, hST, hS⟩ := hS
          refine (Set.encard_le_encard ?_).trans ((hTs S hST).bound j)
          rintro a ⟨S', -, hS', ha⟩
          exact hφu β hβ _ _ hS' hS ▸ ha
        · refine le_of_eq_of_le (Set.encard_eq_zero.mpr ?_) zero_le
          exact Set.eq_empty_iff_forall_notMem.mpr fun a ⟨S, hST, h, _⟩ ↦ hS ⟨S, hST, h⟩
      have h₂ : {a | ∃ g ∈ omegaFunsIn V, ZFSet.pair β g ∈ r ∧
          ZFSet.pair (zfNat j) a ∈ g}.encard ≤ 1 := by
        refine Set.encard_le_one_iff.mpr ?_
        rintro a b ⟨g, hg, hgr, ha⟩ ⟨g', -, hgr', hb⟩
        obtain rfl := hrn.2 _ _ _ hgr hgr'
        exact (isFunction_of_isFunc (mem_omegaFunsIn.mp hg).2).2 _ _ _ ha hb
      refine (Set.encard_le_encard (t := {a | ∃ S ∈ T, ZFSet.pair β S ∈ φ ∧
        ZFSet.pair (zfNat j) a ∈ S} ∪ {a | ∃ g ∈ omegaFunsIn V, ZFSet.pair β g ∈ r ∧
          ZFSet.pair (zfNat j) a ∈ g}) ?_).trans ((Set.encard_union_le _ _).trans ?_)
      · rintro a ⟨β', hβ', hi', h⟩
        obtain rfl := hinj β hβ β' hβ' i hi hβi hi'
        exact h
      · exact_mod_cast add_le_add h₁ h₂
    · refine le_of_eq_of_le (Set.encard_eq_zero.mpr ?_) zero_le
      exact Set.eq_empty_iff_forall_notMem.mpr fun a ⟨β, hβ, h, _⟩ ↦ hex ⟨β, hβ, h⟩
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable (P := fun j a ↦
    (∀ b ∈ ZFSet.omega.{u}, ZFSet.pair j b ∈ π → a ∈ b) ∧
      ∀ i ∈ ZFSet.omega.{u}, i ⊆ j → ¬ Bad i j a) hω hω (by zfdef [hbad]) fun j hj ↦ by
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    by_contra hno
    push Not at hno
    have hsub : (fun a : ℕ ↦ zfNat.{u} a) '' Set.Iio (P j) ⊆
        ⋃ i ∈ Finset.range (j + 1), {a | Bad (zfNat i) (zfNat j) a} := by
      rintro _ ⟨a, ha, rfl⟩
      obtain ⟨i, hi, hij, hb⟩ := hno _ (zfNat_mem_omega a) fun b _ hb ↦
        hπ.eq hb ▸ zfNat_mem_iff.mpr ha
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      exact Set.mem_biUnion (Finset.mem_coe.mpr (Finset.mem_range.mpr
        (Nat.lt_succ_of_le (zfNat_subset_iff.mp hij)))) hb
    have hle := (Set.encard_le_encard hsub).trans ((Finset.set_encard_biUnion_le _ _).trans
      (Finset.sum_le_sum fun i _ ↦ hsize _ (zfNat_mem_omega i) j))
    rw [zfNat_injective.encard_image, Finset.sum_const, Finset.card_range, nsmul_eq_mul,
      ← Finset.coe_range, Set.encard_coe_eq_coe_finsetCard, Finset.card_range] at hle
    have : P j ≤ (j + 1) * (s j + 1) := by exact_mod_cast hle
    have := hP j
    omega
  have hval {j a : ZFSet.{u}} (h : ZFSet.pair j a ∈ f) : apply f j = a :=
    apply_eq_of_mem (isFunction_of_isFunc hff) h
  refine ⟨f, mem_omegaFunsIn.mpr ⟨hf, hff⟩, fun z hz j hj a _ he b hb hjb ↦ ?_,
    fun β hβ S hS hβS ↦ ?_, fun β hβ g hg hβg ↦ ?_⟩
  · exact hval (he ▸ hz) ▸ (hfs j hj).1 b hb hjb
  all_goals
    obtain ⟨i, hi, -⟩ := hef.2 β hβ
    have hiω := (ZFSet.pair_mem_prod.mp (hef.1 hi)).2
    refine ⟨i, hiω, fun j hj hij a _ ha h ↦ ?_⟩
  · exact (hfs j hj).2 i hiω hij ⟨β, hβ, hi, .inl ⟨S, hS, hβS, (hval ha).symm ▸ h⟩⟩
  · exact (hfs j hj).2 i hiω hij ⟨β, hβ, hi, .inr ⟨g, hg, hβg, (hval ha).symm ▸ h⟩⟩

/-- **Families avoiding small slaloms.** Under CH there is a sequence of length `ω₁` of eventually
different functions bounded by `P` which avoids all slaloms of width `s`, if `P` is large in
comparison with `s`. -/
theorem exists_avoiding (hCH : CHIn V) (hσ : Width V s σ) (hπ : Width V P π)
    (hP : ∀ j, (j + 1) * (s j + 1) < P j) : ∃ x, IsFamily V P x ∧ Avoiding V s x := by
  have hω := omega_mem (M := V)
  have hωω := prod_mem hω hω
  have hPω := powersetIn_mem hω
  have h2 := powersetIn_mem hωω
  have h1 := aleph1In_mem (M := V)
  have ho := isOrdinal_aleph1In (M := V)
  have hF := omegaFunsIn_mem (M := V)
  have hσV := hσ.mem
  have hinj := definable_hasInjectionIn (V := V)
  let T := ZFSet.sep (Slimly V σ) (powersetIn V (ZFSet.prod ZFSet.omega ZFSet.omega))
  have hT : T ∈ V := sep_mem_of_definable (by unfold Slimly; zfdef [hinj]) h2
  have hTi {S} : S ∈ T ↔ Slim V ZFSet.omega s S := by
    refine ZFSet.mem_sep.trans ⟨fun ⟨h, h'⟩ ↦ ?_, fun h ↦ ?_⟩
    · obtain ⟨hS, hSs⟩ := (mem_powersetIn hωω).mp h
      exact (slimly_iff hσ hS hSs).mp h'
    · exact ⟨(mem_powersetIn hωω).mpr ⟨h.mem, h.sub⟩, (slimly_iff hσ h.mem h.sub).mpr h⟩
  have h0 : ∅ ∈ T := hTi.mpr ⟨empty_mem V, ZFSet.empty_subset _, fun n ↦
    le_of_eq_of_le (Set.encard_eq_zero.mpr (Set.eq_empty_iff_forall_notMem.mpr
      fun _ ↦ ZFSet.notMem_empty _)) zero_le⟩
  have hT1 : HasInjectionIn V T (aleph1In V) :=
    hasInjectionIn_trans hT h2 h1 (hasInjectionIn_of_subset hT fun _ h ↦ (ZFSet.mem_sep.mp h).1)
      (hasInjectionIn_trans h2 hPω h1
        (hasInjectionIn_powersetIn_of_hasInjectionIn hωω hω hasInjectionIn_omega_prod_omega) hCH)
  obtain ⟨φ, hφ, hφf, hφs⟩ := hasSurjectionIn_of_hasInjectionIn hT h1 h0 hT1
  have hid : ZFSet.prod ZFSet.omega.{u} {∅} ∈ omegaFunsIn V := by
    refine mem_omegaFunsIn.mpr ⟨prod_mem hω (singleton_mem (empty_mem V)), fun z hz ↦ ?_,
      fun a ha ↦ ⟨∅, ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.mem_singleton.mpr rfl⟩,
        fun b hb ↦ ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hb).2⟩⟩
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.mem_singleton.mp hb ▸ ZFSet.omega_zero⟩
  have hπV := hπ.mem
  obtain ⟨t, ht, hstep⟩ := exists_ord_seq_of_step h1 ho hF hid
    (Step := Step T (omegaFunsIn V) φ π) (by unfold Step; zfdef) fun α hα r hr hrf _ ↦
      exists_step (s := s) hπ hT (fun S hS ↦ hTi.mp hS) hφ
        (fun β _ S S' h h' ↦ (isFunction_of_isFunc hφf).2 _ _ _ h h') hP (trans h1 hα)
        (isCountableIn_of_mem_aleph1In hα) hr hrf
  obtain ⟨htV, htf⟩ := (mem_funsIn h1 hF).mp ht
  have htn := isFunction_of_isFunc htf
  have hta {l} (hl : l ∈ aleph1In V) : ZFSet.pair l (apply t l) ∈ t :=
    pair_apply_mem htn ((dom_eq_of_isFunc htf).symm ▸ hl)
  have htF {l} (hl : l ∈ aleph1In V) := apply_mem_codomain htf hl
  let x := ZFSet.pairSep (fun l z ↦ ∃ f ∈ omegaFunsIn V, ZFSet.pair l f ∈ t ∧ z ∈ f)
    (aleph1In V) (ZFSet.prod ZFSet.omega ZFSet.omega)
  have hx : x ∈ V := pairSep_mem (by zfdef) h1 hωω
  have hxi {l z} : ZFSet.pair l z ∈ x ↔ l ∈ aleph1In V ∧ z ∈ apply t l := by
    constructor
    · intro h
      obtain ⟨_, hl, _, -, he, f, -, hf, hz⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hl, (apply_eq_of_mem htn hf).symm ▸ hz⟩
    · exact fun ⟨hl, hz⟩ ↦ ZFSet.mem_pairSep.mpr ⟨l, hl, z,
        (mem_omegaFunsIn.mp (htF hl)).2.1 hz, rfl, _, htF hl, hta hl, hz⟩
  have hω2 {l j a} (hl : l ∈ aleph1In V) (h : ZFSet.pair j a ∈ apply t l) :=
    ZFSet.pair_mem_prod.mp ((mem_omegaFunsIn.mp (htF hl)).2.1 h)
  refine ⟨x, ⟨hx, fun z hz ↦ ?_, fun l hl j ↦ ?_, fun l hl l' hl' ↦ ?_⟩, fun S hS ↦ ?_⟩
  · obtain ⟨l, hl, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hl, hy⟩
  · have hff := (mem_omegaFunsIn.mp (htF hl)).2
    obtain ⟨a, ha, huniq⟩ := hff.2 _ (zfNat_mem_omega j)
    have haω := (hω2 hl ha).2
    have hlt := (hstep l hl).1 _ ha _ (zfNat_mem_omega j) a haω rfl _ (zfNat_mem_omega (P j))
      (hπ.val j)
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp haω
    refine ⟨a, zfNat_mem_iff.mp hlt, fun b ↦ hxi.trans ⟨fun h ↦ huniq b h.2, ?_⟩⟩
    rintro rfl
    exact ⟨hl, ha⟩
  · have hl₁ := ho.isTransitive _ hl hl'
    obtain ⟨m, hm, h⟩ := (hstep l hl).2.2 l' hl' _ (htF hl₁)
      (mem_restrict.mpr ⟨hta hl₁, l', hl', _, rfl⟩)
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    filter_upwards [Filter.eventually_ge_atTop m] with j hj a ha ha'
    have ha := (hxi.mp ha).2
    exact h _ (zfNat_mem_omega j) (zfNat_subset_iff.mpr hj) a (hω2 hl ha).2 ha (hxi.mp ha').2
  · obtain ⟨β, hβ, hβS⟩ := hφs S (hTi.mpr hS)
    refine ⟨insert β β, isLimitOrdinal_aleph1In.2.2 β hβ, fun l hl hβl ↦ ?_⟩
    obtain ⟨m, hm, h⟩ := (hstep l hl).2.1 β (hβl (ZFSet.mem_insert _ _)) S (hTi.mpr hS) hβS
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    filter_upwards [Filter.eventually_ge_atTop m] with j hj a ha
    have ha := (hxi.mp ha).2
    exact h _ (zfNat_mem_omega j) (zfNat_subset_iff.mpr hj) a (hω2 hl ha).2 ha

/-- A sequence of functions which avoids slaloms in a model still avoids slaloms in an extension
which localizes functions, if the width is smaller by a factor in the class of widths. -/
theorem Avoiding.extend {M : Set ZFSet.{u}} [TransitiveModel M] {𝒲 : WidthClass M}
    {𝓑 : (ℕ → ℕ) → Prop} {c s' : ℕ → ℕ} {γ δ : ZFSet.{u}} (h : Avoiding V s x)
    (hx : IsFamily V P x) (hπ : Width V P π) (hMV : M ⊆ V) (hVW : V ⊆ W)
    (h1 : aleph1In W = aleph1In V) (hL : LocalizesIn 𝒲 𝓑 V W)
    (hpow : ∀ b, 𝓑 b → 𝓑 fun n ↦ 2 ^ b n) (hPb : 𝓑 P) (hγ : Width M c γ) (hc : Grows c)
    (hc1 : ∀ n, 1 ≤ c n) (hcw : 𝒲.Wide c) (hδ : Width M s' δ) (hs : ∀ n, s' n * c n ≤ s n) :
    Avoiding W s' x := by
  intro S hS
  have hω := omega_mem (M := V)
  have hπV := hπ.mem
  let F := ZFSet.pairSep (fun j a ↦ ∀ b ∈ ZFSet.omega.{u}, ZFSet.pair j b ∈ π → a ∈ b)
    ZFSet.omega ZFSet.omega
  have hF : F ∈ V := pairSep_mem (by zfdef) hω hω
  have hFi {j : ℕ} {a} : ZFSet.pair (zfNat j) a ∈ F ↔ a ∈ zfNat (P j) := by
    constructor
    · intro h
      obtain ⟨_, -, _, -, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact h _ (zfNat_mem_omega _) (hπ.val j)
    · intro h
      exact ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega j, a,
        isOrdinal_omega.isTransitive _ (zfNat_mem_omega _) h, rfl, fun b _ hb ↦ hπ.eq hb ▸ h⟩
  have hFb : BoundedIn 𝓑 F := ⟨P, hPb, fun n ↦ by
    have : slice F n = {a | a ∈ zfNat (P n)} := Set.ext fun a ↦ hFi
    rw [this]
    exact (size_zfNat (P n)).le⟩
  have hSF : S ∩ F ∈ W := inter_mem hS.mem (hVW hF)
  obtain ⟨T, hT, hST⟩ := hL.cover hMV hVW hδ hγ hc hc1 hpow hcw omega_mem hF hFb
    (U := S ∩ F) ⟨hSF, fun z hz ↦ hS.sub (ZFSet.mem_inter.mp hz).1, fun n ↦
      (Set.encard_le_encard (slice_mono (fun z hz ↦ (ZFSet.mem_inter.mp hz).1) n)).trans
        (hS.bound n)⟩ fun z hz ↦ (ZFSet.mem_inter.mp hz).2
  obtain ⟨ξ, hξ, hξT⟩ := h T (hT.mono hs)
  refine ⟨ξ, h1 ▸ hξ, fun l hl hξl ↦ ?_⟩
  have hl := h1 ▸ hl
  filter_upwards [hξT l hl hξl] with j hj a ha haS
  obtain ⟨b, hb, hu⟩ := hx.val l hl j
  obtain rfl := (hu a).mp ha
  exact hj _ ha (hST (ZFSet.mem_inter.mpr ⟨haS, hFi.mpr (zfNat_mem_iff.mpr hb)⟩))

end TopologyByExample.Forcing.CreatureQSet
