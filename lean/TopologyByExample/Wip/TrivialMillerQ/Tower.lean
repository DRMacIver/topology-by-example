/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureQSet.AvoidingFamily
import all TopologyByExample.Forcing.CreatureQSet.AvoidingFamily
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PartitionForcing.SlalomStep
import Mathlib.Data.Set.Card.Arithmetic
import Mathlib.Order.Filter.Finite

/-!
# Families of functions in a system of large sets

Let a set of forbidden values be given for each countable ordinal and each place, such that finitely
many of the ordinals leave many values at almost all places. Under CH there is a sequence of length
`ω₁` of eventually different bounded functions which avoids all small slaloms, and in which the
function with index `l` has no value forbidden by an ordinal up to `l` at almost all places.

* `exists_function`: one function for countably many conditions.
* `exists_family`: the sequence.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TrivialMiller

open TransitiveModel PartitionForcing ProperPreservation CreatureQSet

variable {V : Set ZFSet.{u}} [TransitiveModel V] {α π σ E : ZFSet.{u}} {s P : ℕ → ℕ}

/-- **One function for countably many conditions.** If finitely many of the conditions leave a
value at almost all places, then there is a function which satisfies each of the conditions at
almost all places. -/
theorem exists_function {Bad : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hBad : Definable3 V Bad)
    (hπ : Width V P π) (hP : ∀ j, 0 < P j) (hαc : IsCountableIn V α)
    (hfin : ∀ F : Finset ZFSet.{u}, (∀ β ∈ F, β ∈ α) → ∀ᶠ j : ℕ in Filter.atTop, ∃ a < P j,
      ∀ β ∈ F, ¬ Bad β (zfNat j) (zfNat a)) :
    ∃ f ∈ omegaFunsIn V,
      (∀ z ∈ f, ∀ j ∈ ZFSet.omega.{u}, ∀ a ∈ ZFSet.omega.{u}, z = ZFSet.pair j a →
        ∀ b ∈ ZFSet.omega.{u}, ZFSet.pair j b ∈ π → a ∈ b) ∧
      ∀ β ∈ α, ∃ m ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u}, m ⊆ j →
        ∀ a ∈ ZFSet.omega.{u}, ZFSet.pair j a ∈ f → ¬ Bad β j a := by
  classical
  have hω := omega_mem (M := V)
  have hπV := hπ.mem
  obtain ⟨e, he, hef, hinj⟩ := hαc
  have hαV : α ∈ V := by
    have : dom e = α := dom_eq_of_isFunc hef
    exact this ▸ dom_mem he
  let Ok (a i j : ZFSet.{u}) := (∀ b ∈ ZFSet.omega.{u}, ZFSet.pair j b ∈ π → a ∈ b) ∧
    ∀ β ∈ α, ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair β n ∈ e → n ⊆ i → ¬ Bad β j a
  have hOk : Definable3 V Ok := by unfold Ok; zfdef [hBad]
  have hmono {a i i' j : ZFSet.{u}} (h : i ⊆ i') (ha : Ok a i' j) : Ok a i j :=
    ⟨ha.1, fun β hβ n hn hβn hni ↦ ha.2 β hβ n hn hβn (hni.trans h)⟩
  have hbd {a j : ℕ} (ha : a < P j) : ∀ b ∈ ZFSet.omega.{u}, ZFSet.pair (zfNat j) b ∈ π →
      zfNat a ∈ b := fun b _ hb ↦ hπ.eq hb ▸ zfNat_mem_iff.mpr ha
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable (P := fun j a ↦
    (∀ b ∈ ZFSet.omega.{u}, ZFSet.pair j b ∈ π → a ∈ b) ∧
      ∀ i ∈ ZFSet.omega.{u}, i ⊆ j → (∃ a' ∈ ZFSet.omega.{u}, Ok a' i j) → Ok a i j) hω hω
      (by zfdef [hOk]) fun j hj ↦ by
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    by_cases hex : ∃ i ≤ j, ∃ a' ∈ ZFSet.omega.{u}, Ok a' (zfNat i) (zfNat j)
    · obtain ⟨i₀, h₀, h₀'⟩ := hex
      let Q (i : ℕ) := ∃ a' ∈ ZFSet.omega.{u}, Ok a' (zfNat i) (zfNat j)
      obtain ⟨a, ha, hao⟩ := Nat.findGreatest_spec (P := Q) h₀ h₀'
      refine ⟨a, ha, hao.1, fun i hi hij hiQ ↦ ?_⟩
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      exact hmono (zfNat_subset_iff.mpr
        (Nat.le_findGreatest (P := Q) (zfNat_subset_iff.mp hij) hiQ)) hao
    · refine ⟨zfNat 0, zfNat_mem_omega 0, hbd (hP j), fun i hi hij hiQ ↦ (hex ?_).elim⟩
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      exact ⟨i, zfNat_subset_iff.mp hij, hiQ⟩
  have hval {j a : ZFSet.{u}} (h : ZFSet.pair j a ∈ f) : apply f j = a :=
    apply_eq_of_mem (isFunction_of_isFunc hff) h
  refine ⟨f, mem_omegaFunsIn.mpr ⟨hf, hff⟩, fun z hz j hj a _ h b hb hjb ↦
    hval (h ▸ hz) ▸ (hfs j hj).1 b hb hjb, fun β hβ ↦ ?_⟩
  obtain ⟨i, hi, -⟩ := hef.2 β hβ
  have hiω := (ZFSet.pair_mem_prod.mp (hef.1 hi)).2
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hiω
  have hF : {β | β ∈ α ∧ ∃ m ≤ n, ZFSet.pair β (zfNat m) ∈ e}.Finite := by
    refine ((Set.finite_le_nat n).biUnion (t := fun m ↦ {β | β ∈ α ∧ ZFSet.pair β (zfNat m) ∈ e})
      fun m _ ↦ Set.Subsingleton.finite fun β h β' h' ↦ hinj β h.1 β' h'.1 _ (zfNat_mem_omega m)
        h.2 h'.2).subset ?_
    rintro β ⟨hβ, m, hm, h⟩
    exact Set.mem_biUnion (show m ∈ {i | i ≤ n} from hm) ⟨hβ, h⟩
  obtain ⟨m, hm⟩ := Filter.eventually_atTop.mp (hfin hF.toFinset fun β hβ ↦
    ((Set.Finite.mem_toFinset hF).mp hβ).1)
  refine ⟨zfNat (max m n), zfNat_mem_omega _, fun j hj hmj a _ ha ↦ ?_⟩
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
  have hmj := zfNat_subset_iff.mp hmj
  obtain ⟨a', ha', hab⟩ := hm j (le_of_max_le_left hmj)
  have h := (hfs _ hj).2 _ hiω (zfNat_subset_iff.mpr (le_of_max_le_right hmj))
    ⟨_, zfNat_mem_omega a', hbd ha', fun β' hβ' k hk hk' hkn ↦ by
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
      exact hab β' ((Set.Finite.mem_toFinset hF).mpr ⟨hβ', k, zfNat_subset_iff.mp hkn, hk'⟩)⟩
  exact hval ha ▸ h.2 β hβ _ hiω hi (fun _ h ↦ h)

/-- The step of the recursion. -/
private def Step' (T F φ E π α r f : ZFSet.{u}) : Prop :=
  CreatureQSet.Step T F φ π α r f ∧
  ∀ β ∈ insert α α, ∃ m ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u}, m ⊆ j →
    ∀ a ∈ ZFSet.omega.{u}, ZFSet.pair j a ∈ f → ZFSet.pair β (ZFSet.pair j a) ∉ E

private theorem exists_step' {T φ r : ZFSet.{u}} (hπ : Width V P π) (hT : T ∈ V)
    (hTs : ∀ S ∈ T, Slim V ZFSet.omega s S) (hφ : φ ∈ V) (hE : E ∈ V)
    (hφu : ∀ β ∈ α, ∀ S S', ZFSet.pair β S ∈ φ → ZFSet.pair β S' ∈ φ → S = S')
    (hP : ∀ j, 0 < P j) (hα : α ∈ aleph1In V)
    (hEl : ∀ F : Finset ZFSet.{u}, (∀ β ∈ F, β ∈ aleph1In V) → ∀ c : ℕ,
      ∀ᶠ j : ℕ in Filter.atTop, (c * (s j + 1) : ℕ) < {a : ℕ | a < P j ∧
        ∀ β ∈ F, ZFSet.pair β (ZFSet.pair (zfNat j) (zfNat a)) ∉ E}.encard)
    (hr : r ∈ V) (hrf : ZFSet.IsFunc α (omegaFunsIn V) r) :
    ∃ f ∈ omegaFunsIn V, Step' T (omegaFunsIn V) φ E π α r f := by
  classical
  have hF := omegaFunsIn_mem (M := V)
  have hrn := isFunction_of_isFunc hrf
  have hαV := trans aleph1In_mem hα
  have hα' : insert α α ∈ aleph1In V := isLimitOrdinal_aleph1In.2.2 α hα
  let Bad (β j a : ZFSet.{u}) := (β ∈ α ∧ ((∃ S ∈ T, ZFSet.pair β S ∈ φ ∧ ZFSet.pair j a ∈ S) ∨
    ∃ g ∈ omegaFunsIn V, ZFSet.pair β g ∈ r ∧ ZFSet.pair j a ∈ g)) ∨
      ZFSet.pair β (ZFSet.pair j a) ∈ E
  have hbad : Definable3 V Bad := by unfold Bad; zfdef
  let B (β : ZFSet.{u}) (j : ℕ) : Set ℕ := {a | β ∈ α ∧
    ((∃ S ∈ T, ZFSet.pair β S ∈ φ ∧ ZFSet.pair (zfNat j) (zfNat a) ∈ S) ∨
      ∃ g ∈ omegaFunsIn V, ZFSet.pair β g ∈ r ∧ ZFSet.pair (zfNat j) (zfNat a) ∈ g)}
  have hsize (β : ZFSet.{u}) (j : ℕ) : (B β j).encard ≤ (s j + 1 : ℕ) := by
    by_cases hβ : β ∈ α
    swap
    · refine le_of_eq_of_le (Set.encard_eq_zero.mpr ?_) zero_le
      exact Set.eq_empty_iff_forall_notMem.mpr fun a h ↦ hβ h.1
    have h₁ : {a : ℕ | ∃ S ∈ T, ZFSet.pair β S ∈ φ ∧ ZFSet.pair (zfNat j) (zfNat a) ∈ S}.encard ≤
        s j := by
      by_cases hS : ∃ S ∈ T, ZFSet.pair β S ∈ φ
      · obtain ⟨S, hST, hS⟩ := hS
        refine le_trans ?_ ((hTs S hST).bound j)
        rw [← zfNat_injective.encard_image]
        refine Set.encard_le_encard ?_
        rintro _ ⟨a, ⟨S', -, hS', ha⟩, rfl⟩
        exact hφu β hβ _ _ hS' hS ▸ ha
      · refine le_of_eq_of_le (Set.encard_eq_zero.mpr ?_) zero_le
        exact Set.eq_empty_iff_forall_notMem.mpr fun a ⟨S, hST, h, _⟩ ↦ hS ⟨S, hST, h⟩
    have h₂ : {a : ℕ | ∃ g ∈ omegaFunsIn V, ZFSet.pair β g ∈ r ∧
        ZFSet.pair (zfNat j) (zfNat a) ∈ g}.encard ≤ 1 := by
      refine Set.encard_le_one_iff.mpr ?_
      rintro a b ⟨g, hg, hgr, ha⟩ ⟨g', -, hgr', hb⟩
      obtain rfl := hrn.2 _ _ _ hgr hgr'
      exact zfNat_injective ((isFunction_of_isFunc (mem_omegaFunsIn.mp hg).2).2 _ _ _ ha hb)
    refine (Set.encard_le_encard (t := {a : ℕ | ∃ S ∈ T, ZFSet.pair β S ∈ φ ∧
      ZFSet.pair (zfNat j) (zfNat a) ∈ S} ∪ {a : ℕ | ∃ g ∈ omegaFunsIn V, ZFSet.pair β g ∈ r ∧
        ZFSet.pair (zfNat j) (zfNat a) ∈ g}) fun a (h : a ∈ B β j) ↦ h.2).trans
          ((Set.encard_union_le _ _).trans ?_)
    exact_mod_cast add_le_add h₁ h₂
  obtain ⟨f, hf, h1, h2⟩ := exists_function hbad hπ hP (isCountableIn_of_mem_aleph1In hα')
    fun F hFα ↦ by
      have ho := isOrdinal_aleph1In (M := V)
      filter_upwards [hEl F (fun β hβ ↦ ho.isTransitive _ hα' (hFα β hβ)) F.card] with j hj
      by_contra! hno
      refine absurd hj (not_lt.mpr ?_)
      refine (Set.encard_le_encard (t := ⋃ β ∈ F, B β j) ?_).trans
        ((Finset.set_encard_biUnion_le _ _).trans ((Finset.sum_le_sum fun β _ ↦
          hsize β j).trans ?_))
      · rintro a ⟨ha, haE⟩
        obtain ⟨β, hβ, hb⟩ := hno a ha
        exact Set.mem_biUnion (Finset.mem_coe.mpr hβ) (hb.resolve_right (haE β hβ))
      · rw [Finset.sum_const, nsmul_eq_mul]
        exact_mod_cast le_rfl
  refine ⟨f, hf, ⟨h1, fun β hβ S hS hβS ↦ ?_, fun β hβ g hg hβg ↦ ?_⟩, fun β hβ ↦ ?_⟩
  · obtain ⟨m, hm, h⟩ := h2 β (ZFSet.mem_insert_of_mem _ hβ)
    exact ⟨m, hm, fun j hj hmj a ha haf haS ↦
      h j hj hmj a ha haf (.inl ⟨hβ, .inl ⟨S, hS, hβS, haS⟩⟩)⟩
  · obtain ⟨m, hm, h⟩ := h2 β (ZFSet.mem_insert_of_mem _ hβ)
    exact ⟨m, hm, fun j hj hmj a ha haf haS ↦
      h j hj hmj a ha haf (.inl ⟨hβ, .inr ⟨g, hg, hβg, haS⟩⟩)⟩
  · obtain ⟨m, hm, h⟩ := h2 β hβ
    exact ⟨m, hm, fun j hj hmj a ha haf haE ↦ h j hj hmj a ha haf (.inr haE)⟩

/-- **Families in a system of large sets.** Under CH there is a sequence of length `ω₁` of
eventually different functions bounded by `P` which avoids all slaloms of width `s`. Moreover, the
function with index `l` avoids the values forbidden by each ordinal up to `l` at almost all
places. -/
theorem exists_family (hCH : CHIn V) (hσ : Width V s σ) (hπ : Width V P π) (hE : E ∈ V)
    (hP : ∀ j, 0 < P j)
    (hEl : ∀ F : Finset ZFSet.{u}, (∀ β ∈ F, β ∈ aleph1In V) → ∀ c : ℕ,
      ∀ᶠ j : ℕ in Filter.atTop, (c * (s j + 1) : ℕ) < {a : ℕ | a < P j ∧
        ∀ β ∈ F, ZFSet.pair β (ZFSet.pair (zfNat j) (zfNat a)) ∉ E}.encard) :
    ∃ x, IsFamily V P x ∧ Avoiding V s x ∧ ∀ l ∈ aleph1In V, ∀ d ∈ insert l l,
      ∀ᶠ j : ℕ in Filter.atTop, ∀ a, ZFSet.pair l (ZFSet.pair (zfNat j) a) ∈ x →
        ZFSet.pair d (ZFSet.pair (zfNat j) a) ∉ E := by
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
    (Step := Step' T (omegaFunsIn V) φ E π) (by unfold Step' CreatureQSet.Step; zfdef)
    fun α hα r hr hrf _ ↦
      exists_step' (s := s) hπ hT (fun S hS ↦ hTi.mp hS) hφ hE
        (fun β _ S S' h h' ↦ (isFunction_of_isFunc hφf).2 _ _ _ h h') hP hα hEl hr hrf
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
  refine ⟨x, ⟨hx, fun z hz ↦ ?_, fun l hl j ↦ ?_, fun l hl l' hl' ↦ ?_⟩, fun S hS ↦ ?_,
    fun l hl d hd ↦ ?_⟩
  · obtain ⟨l, hl, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hl, hy⟩
  · have hff := (mem_omegaFunsIn.mp (htF hl)).2
    obtain ⟨a, ha, huniq⟩ := hff.2 _ (zfNat_mem_omega j)
    have haω := (hω2 hl ha).2
    have hlt := (hstep l hl).1.1 _ ha _ (zfNat_mem_omega j) a haω rfl _ (zfNat_mem_omega (P j))
      (hπ.val j)
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp haω
    refine ⟨a, zfNat_mem_iff.mp hlt, fun b ↦ hxi.trans ⟨fun h ↦ huniq b h.2, ?_⟩⟩
    rintro rfl
    exact ⟨hl, ha⟩
  · have hl₁ := ho.isTransitive _ hl hl'
    obtain ⟨m, hm, h⟩ := (hstep l hl).1.2.2 l' hl' _ (htF hl₁)
      (mem_restrict.mpr ⟨hta hl₁, l', hl', _, rfl⟩)
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    filter_upwards [Filter.eventually_ge_atTop m] with j hj a ha ha'
    have ha := (hxi.mp ha).2
    exact h _ (zfNat_mem_omega j) (zfNat_subset_iff.mpr hj) a (hω2 hl ha).2 ha (hxi.mp ha').2
  · obtain ⟨β, hβ, hβS⟩ := hφs S (hTi.mpr hS)
    refine ⟨insert β β, isLimitOrdinal_aleph1In.2.2 β hβ, fun l hl hβl ↦ ?_⟩
    obtain ⟨m, hm, h⟩ := (hstep l hl).1.2.1 β (hβl (ZFSet.mem_insert _ _)) S (hTi.mpr hS) hβS
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    filter_upwards [Filter.eventually_ge_atTop m] with j hj a ha
    have ha := (hxi.mp ha).2
    exact h _ (zfNat_mem_omega j) (zfNat_subset_iff.mpr hj) a (hω2 hl ha).2 ha
  · obtain ⟨m, hm, h⟩ := (hstep l hl).2 d hd
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    filter_upwards [Filter.eventually_ge_atTop m] with j hj a ha
    have ha := (hxi.mp ha).2
    exact h _ (zfNat_mem_omega j) (zfNat_subset_iff.mpr hj) a (hω2 hl ha).2 ha

end TopologyByExample.Forcing.TrivialMiller
