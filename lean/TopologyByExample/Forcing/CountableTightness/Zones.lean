/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CountableTightness.Shrink
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.TreePoset.Params

/-!
# Zones

Let `K` be a countable elementary submodel, and let `ζ` be a sequence of limit ordinals in `K` which
is cofinal in `K ∩ ω₁`. A *track* on a finite set `v` of indices is a set of triples `(k, (b, y))`
with infinitely many `k`, where `b` is a box in `K` on `v` which meets the closed sets with number
`ζ k`, and `y < ζ k`. The *zone* of a track contains the points of `K` which belong, for one of
these triples, to the box `b` and to the closed sets with number `y`. At the indices outside `v` it
contains all points of `K`.

We show that a track can be extended to more indices. A *limit* of a track is a cluster point of
the products of the boxes and closed sets. Around each limit there is a track with boxes whose
closures are contained in a given neighbourhood of the limit.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SpacePromise

open TransitiveModel TreePoset PPointLimit PartitionTight

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X U A : ZFSet.{u}}
variable {K N T W ζ f b d e i k o p s t v w x y z β γ θ υ : ZFSet.{u}}

/-- A sequence of limit ordinals in `K` which is cofinal in the countable ordinals of `K`. -/
structure Heights (V : Set ZFSet.{u}) [TransitiveModel V] (K ζ : ZFSet.{u}) : Prop where
  mem : ζ ∈ V
  func : ZFSet.IsFunc ZFSet.omega (aleph1In V) ζ
  lim : ∀ k ∈ ZFSet.omega, Lim (apply ζ k)
  model : ∀ k ∈ ZFSet.omega, apply ζ k ∈ K
  late : ∀ y ∈ aleph1In V, y ∈ K → ∃ n ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, n ∈ k → y ∈ apply ζ k

/-- A set of triples of a natural number, a box and a countable ordinal. -/
abbrev trips (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u}) : ZFSet.{u} :=
  powersetIn V (ZFSet.prod ZFSet.omega (ZFSet.prod (boxes V X) (aleph1In V)))

/-- Infinitely many boxes in `K` on `v`, each with a number smaller than the limit number. -/
def Track (V : Set ZFSet.{u}) [TransitiveModel V] (X U A K ζ v W : ZFSet.{u}) : Prop :=
  (∀ n ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, n ∈ k ∧ ∃ b ∈ boxes V X, ∃ y ∈ aleph1In V,
    ZFSet.pair k (ZFSet.pair b y) ∈ W) ∧
  ∀ k ∈ ZFSet.omega, ∀ b ∈ boxes V X, ∀ y ∈ aleph1In V, ZFSet.pair k (ZFSet.pair b y) ∈ W →
    ZFSet.IsFunc v (aleph1In V) b ∧ b ∈ K ∧ ∀ z ∈ aleph1In V, ZFSet.pair k z ∈ ζ →
      y ∈ z ∧ Meets V X U A z b

/-- If `i` is in `v`, the point `x` belongs to one of the boxes and to the closed set with the
number given with this box. -/
def ZoneAt (V : Set ZFSet.{u}) [TransitiveModel V] (X U A v W i x : ZFSet.{u}) : Prop :=
  i ∈ v → ∃ k ∈ ZFSet.omega, ∃ b ∈ boxes V X, ∃ y ∈ aleph1In V, ZFSet.pair k (ZFSet.pair b y) ∈ W ∧
    At A i y x ∧ ∀ γ ∈ aleph1In V, ZFSet.pair i γ ∈ b → At U i γ x

/-- The zone of some track. -/
def Good (V : Set ZFSet.{u}) [TransitiveModel V] (X U A K ζ T : ZFSet.{u}) : Prop :=
  ∃ v ∈ b3FinSubsetsIn V X, v ⊆ K ∧ ∃ W ∈ trips V X, Track V X U A K ζ v W ∧
    ∀ i ∈ X, ∀ x ∈ aleph1In V, ZFSet.pair i x ∈ T ↔ i ∈ K ∧ x ∈ K ∧ ZoneAt V X U A v W i x

/-- A cluster point of the products of the boxes and the closed sets with the limit numbers. -/
def Limit (V : Set ZFSet.{u}) [TransitiveModel V] (X U A ζ v W t : ZFSet.{u}) : Prop :=
  ∀ o ∈ tuples V X v, Within V X U t ∅ o → ∀ n ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, n ∈ k ∧
    ∃ b ∈ boxes V X, ∃ y ∈ aleph1In V, ZFSet.pair k (ZFSet.pair b y) ∈ W ∧
      ∃ s ∈ tuples V X v, Within V X U s ∅ o ∧ Within V X U s ∅ b ∧
        ∀ z ∈ aleph1In V, ZFSet.pair k z ∈ ζ → Chooses V A v z s

theorem trips_mem (hX : X ∈ V) : trips V X ∈ V :=
  powersetIn_mem (prod_mem omega_mem (prod_mem (boxes_mem hX) aleph1In_mem))

theorem mem_trips (hX : X ∈ V) : W ∈ trips V X ↔ W ∈ V ∧
    W ⊆ ZFSet.prod ZFSet.omega (ZFSet.prod (boxes V X) (aleph1In V)) :=
  mem_powersetIn (prod_mem omega_mem (prod_mem (boxes_mem hX) aleph1In_mem))

/-- Definable sets of triples. -/
theorem exists_trips (hX : X ∈ V) {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hR : Definable3 V R) : ∃ W ∈ trips V X, ∀ k ∈ ZFSet.omega, ∀ b ∈ boxes V X,
      ∀ y ∈ aleph1In V, ZFSet.pair k (ZFSet.pair b y) ∈ W ↔ R k b y := by
  have h1 := aleph1In_mem (M := V)
  have h2 := boxes_mem (V := V) hX
  let W := ZFSet.sep (fun e ↦ ∃ k ∈ ZFSet.omega, ∃ b ∈ boxes V X, ∃ y ∈ aleph1In V,
    e = ZFSet.pair k (ZFSet.pair b y) ∧ R k b y)
      (ZFSet.prod ZFSet.omega (ZFSet.prod (boxes V X) (aleph1In V)))
  refine ⟨W, (mem_trips hX).mpr ⟨sep_mem_of_definable (by zfdef [hR])
    (prod_mem omega_mem (prod_mem h2 h1)), ZFSet.sep_subset⟩, fun k hk b hb y hy ↦ ?_⟩
  rw [ZFSet.mem_sep]
  constructor
  · rintro ⟨-, k', -, b', -, y', -, he, h⟩
    obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    exact h
  · exact fun h ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hk, ZFSet.pair_mem_prod.mpr ⟨hb, hy⟩⟩,
      k, hk, b, hb, y, hy, rfl, h⟩

/-- A tuple with values in a submodel belongs to the submodel. -/
theorem tuple_mem_model (hK : Model V θ K) (hX : X ∈ V) (hXK : X ∈ K) (hvK : v ⊆ K)
    (hb : b ∈ tuples V X v) (h : ∀ i ∈ v, apply b i ∈ K) : b ∈ K := by
  refine hK.finite_mem hXK ((mem_boxes hX).mp (mem_tuples.mp hb).1).2 fun e he ↦ ?_
  obtain ⟨i, hi, γ, -, rfl⟩ := ZFSet.mem_prod.mp ((mem_tuples.mp hb).2.1 he)
  obtain ⟨-, rfl⟩ := (pair_mem_tuple hb).mp he
  exact hK.pair (hvK hi) (h i hi)

theorem Heights.pair_iff (Z : Heights V K ζ) (hk : k ∈ ZFSet.omega) :
    ZFSet.pair k z ∈ ζ ↔ z = apply ζ k := by
  rw [pair_mem_func Z.func, and_iff_right hk]

theorem Heights.aleph1 (Z : Heights V K ζ) (hk : k ∈ ZFSet.omega) : apply ζ k ∈ aleph1In V :=
  apply_mem_codomain Z.func hk

/-- The maximum of two members of an ordinal. -/
theorem exists_max_mem (hz : z ∈ aleph1In V) (hx : x ∈ z) (hy : y ∈ z) :
    ∃ m ∈ z, x ⊆ m ∧ y ⊆ m :=
  ⟨x ∪ y, union_mem_of_isOrdinal (isOrdinal_aleph1In.mem hz) hx hy,
    fun _ h ↦ ZFSet.mem_union.mpr (.inl h), fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩

theorem omega_mem_trans {n m : ZFSet.{u}} (hk : k ∈ ZFSet.omega) (hn : n ∈ m) (hm : m ∈ k) :
    n ∈ k := (isOrdinal_omega.mem hk).isTransitive.mem_trans hn hm

theorem omega_max {m n : ZFSet.{u}} (hm : m ∈ ZFSet.omega) (hn : n ∈ ZFSet.omega) :
    ∃ k ∈ ZFSet.omega, m ⊆ k ∧ n ⊆ k :=
  ⟨m ∪ n, union_mem_of_isOrdinal isOrdinal_omega hm hn, fun _ h ↦ ZFSet.mem_union.mpr (.inl h),
    fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩

namespace Tame

variable (S : Tame V X U A)

include S

theorem definable_track (hK : K ∈ V) (hζ : ζ ∈ V) : Definable2 V (Track V X U A K ζ) := by
  have h2 := aleph1In_mem (M := V)
  have h3 := boxes_mem (V := V) S.index_mem
  have h4 := S.definable_meets
  unfold Track
  zfdef [h4]

theorem definable_good (hK : K ∈ V) (hζ : ζ ∈ V) : Definable1 V (Good V X U A K ζ) := by
  have h1 := S.index_mem
  have h2 := aleph1In_mem (M := V)
  have h3 := boxes_mem (V := V) h1
  have h4 := trips_mem (V := V) h1
  have h5 := b3FinSubsetsIn_mem (M := V) h1
  have h6 := S.open_mem
  have h7 := S.closed_mem
  have h8 := S.definable_track hK hζ
  unfold Good ZoneAt At
  zfdef [h8]

/-- In the submodel there are basic sets which meet a given closed set. -/
theorem exists_number (hK : Model V θ K) (hXK : X ∈ K) (hUK : U ∈ K) (hAK : A ∈ K) (hi : i ∈ X)
    (hiK : i ∈ K) (hz : z ∈ aleph1In V) (hzK : z ∈ K) :
    ∃ γ ∈ aleph1In V, γ ∈ K ∧ ∃ x ∈ aleph1In V, At A i z x ∧ At U i γ x := by
  have hne : ∃ x, x ∈ K := ⟨X, hXK⟩
  have h1 := hK.aleph1 hXK
  obtain ⟨x, hx, hxA⟩ := S.nonempty i hi z hz
  obtain ⟨γ, hγ, hxU⟩ := S.cover i hi x hx
  obtain ⟨γ', hγK, h⟩ := hK.pick (sep_mem_model hK h1 (R := fun γ ↦ ∃ x ∈ aleph1In V,
    ZFSet.pair i (ZFSet.pair z x) ∈ A ∧ ZFSet.pair i (ZFSet.pair γ x) ∈ U) (by bdef hne))
      ⟨γ, ZFSet.mem_sep.mpr ⟨hγ, x, hx, hxA, hxU⟩⟩
  obtain ⟨hγ', h⟩ := ZFSet.mem_sep.mp h
  exact ⟨γ', hγ', hγK, h⟩

/-- **More indices.** A track can be extended to a larger finite set of indices. -/
theorem exists_extend (hK : Model V θ K) (hXK : X ∈ K) (hUK : U ∈ K) (hAK : A ∈ K)
    (Z : Heights V K ζ) (hv : v ∈ b3FinSubsetsIn V X) (hw : w ∈ b3FinSubsetsIn V X) (hwK : w ⊆ K)
    (hvw : v ⊆ w) (hWV : W ∈ trips V X) (hW : Track V X U A K ζ v W) :
    ∃ W' ∈ trips V X, Track V X U A K ζ w W' ∧ ∀ i x, ZoneAt V X U A w W' i x →
      ZoneAt V X U A v W i x := by
  have hX := S.index_mem
  have h1 := aleph1In_mem (M := V)
  have h3 := boxes_mem (V := V) hX
  have hWV' := ((mem_trips hX).mp hWV).1
  have hζ := Z.mem
  have hKV := hK.elem.1
  have hwV := fin_mem hX hw
  obtain ⟨W', hW', hm⟩ := exists_trips hX (R := fun k d y ↦ (ZFSet.IsFunc w (aleph1In V) d ∧
    d ∈ K ∧ ∀ z ∈ aleph1In V, ZFSet.pair k z ∈ ζ → y ∈ z ∧ Meets V X U A z d) ∧
      ∃ b ∈ boxes V X, ZFSet.pair k (ZFSet.pair b y) ∈ W ∧ b ⊆ d) (by
        zfdef [S.definable_meets])
  refine ⟨W', hW', ⟨fun n hn ↦ ?_, fun k hk b hb y hy h ↦ ((hm k hk b hb y hy).mp h).1⟩,
    fun i x h hi ↦ ?_⟩
  · obtain ⟨k, hk, hnk, b, hb, y, hy, hbW⟩ := hW.1 n hn
    obtain ⟨hbf, hbK, hbz⟩ := hW.2 k hk b hb y hy hbW
    have hbt := mem_tuples.mpr ⟨hb, hbf⟩
    have hz := Z.aleph1 hk
    obtain ⟨hyz, hbz⟩ := hbz _ hz ((Z.pair_iff hk).mpr rfl)
    rw [meets_iff hX hv hbt] at hbz
    have hbsub := hK.countable_subset hbK (CccPrecaliber.isCountableIn_of_finite (trans h3 hb)
      ((mem_boxes hX).mp hb).2)
    obtain ⟨d, hd, hP⟩ := exists_tuple hX hw (P := fun i γ ↦ (i ∈ v → γ = apply b i) ∧ γ ∈ K ∧
      ∃ x ∈ aleph1In V, At A i (apply ζ k) x ∧ At U i γ x) fun i hi ↦ by
        by_cases hiv : i ∈ v
        · exact ⟨_, tuple_apply_mem hbt hiv, fun _ ↦ rfl,
            (hK.unpair (hbsub (mem_of_func hbf hiv))).2, hbz i hiv⟩
        · obtain ⟨γ, hγ, hγK, h⟩ := S.exists_number hK hXK hUK hAK (fin_sub hX hw hi) (hwK hi) hz
            (Z.model k hk)
          exact ⟨γ, hγ, fun h ↦ (hiv h).elim, hγK, h⟩
    have hdB := (mem_tuples.mp hd).1
    refine ⟨k, hk, hnk, d, hdB, y, hy, (hm k hk d hdB y hy).mpr ⟨⟨(mem_tuples.mp hd).2,
      tuple_mem_model hK hX hXK hwK hd fun i hi ↦ (hP i hi).2.1, fun z _ hkz ↦ ?_⟩, b, hb, hbW,
        fun e he ↦ ?_⟩⟩
    · obtain rfl := (Z.pair_iff hk).mp hkz
      exact ⟨hyz, (meets_iff hX hw hd).mpr fun i hi ↦ (hP i hi).2.2⟩
    · obtain ⟨i, hi, γ, -, rfl⟩ := ZFSet.mem_prod.mp (hbf.1 he)
      obtain ⟨-, rfl⟩ := (pair_mem_tuple hbt).mp he
      exact (pair_mem_tuple hd).mpr ⟨hvw hi, ((hP i (hvw hi)).1 hi).symm⟩
  · obtain ⟨k, hk, d, hd, y, hy, hdW, hxA, hxU⟩ := h (hvw hi)
    obtain ⟨-, b, hb, hbW, hbd⟩ := (hm k hk d hd y hy).mp hdW
    exact ⟨k, hk, b, hb, y, hy, hbW, hxA, fun γ hγ h ↦ hxU γ hγ (hbd h)⟩

/-- **Zones of sequences.** -/
theorem exists_good (hKV : K ∈ V) (Z : Heights V K ζ) (hv : v ∈ b3FinSubsetsIn V X)
    (hvK : v ⊆ K) {N' : ZFSet.{u}} (hN'V : N' ∈ V) (hN' : IsInfiniteSubOmega N') (hNN : N' ⊆ N)
    (hβV : β ∈ V) (hβ : ZFSet.IsFunc N (tuples V X v) β) (hυV : υ ∈ V)
    (hυ : ZFSet.IsFunc N (aleph1In V) υ)
    (h : ∀ k ∈ N', apply β k ∈ K ∧ apply υ k ∈ apply ζ k ∧ Meets V X U A (apply ζ k) (apply β k)) :
    ∃ T ∈ powersetIn V (cells V X), Good V X U A K ζ T ∧ ∀ i ∈ X, ∀ x ∈ aleph1In V,
      ZFSet.pair i x ∈ T ↔ i ∈ K ∧ x ∈ K ∧ (i ∈ v → ∃ k ∈ N', At A i (apply υ k) x ∧
        At U i (apply (apply β k) i) x) := by
  have hX := S.index_mem
  have h1 := aleph1In_mem (M := V)
  have hC := cells_mem (V := V) hX
  have hU := S.open_mem
  have hA := S.closed_mem
  have hvV := fin_mem hX hv
  have h3 := boxes_mem (V := V) hX
  obtain ⟨W, hW, hm⟩ := exists_trips hX (R := fun k b y ↦ k ∈ N' ∧ ZFSet.pair k b ∈ β ∧
    ZFSet.pair k y ∈ υ) (by zfdef)
  have hWV := ((mem_trips hX).mp hW).1
  let T := ZFSet.sep (fun e ↦ ∃ i ∈ X, ∃ x ∈ aleph1In V, e = ZFSet.pair i x ∧ i ∈ K ∧ x ∈ K ∧
    ZoneAt V X U A v W i x) (cells V X)
  have hT : T ∈ V := sep_mem_of_definable (by unfold ZoneAt At; zfdef) hC
  have hTm {i x} (hi : i ∈ X) (hx : x ∈ aleph1In V) : ZFSet.pair i x ∈ T ↔ i ∈ K ∧ x ∈ K ∧
      ZoneAt V X U A v W i x := by
    refine ZFSet.mem_sep.trans ⟨?_, fun h ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hx⟩, i, hi, x, hx, rfl,
      h⟩⟩
    rintro ⟨-, i', -, x', -, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  refine ⟨T, (mem_powersetIn hC).mpr ⟨hT, ZFSet.sep_subset⟩, ⟨v, hv, hvK, W, hW, ⟨fun n hn ↦ ?_,
    fun k hk b hb y hy hkW ↦ ?_⟩, fun i hi x hx ↦ hTm hi hx⟩, fun i hi x hx ↦ ?_⟩
  · obtain ⟨k, hk, hnk⟩ := hN'.2 n hn
    have h4 := apply_mem_codomain hβ (hNN hk)
    have h5 := apply_mem_codomain hυ (hNN hk)
    exact ⟨k, hN'.1 hk, hnk, _, (mem_tuples.mp h4).1, _, h5, (hm k (hN'.1 hk) _
      (mem_tuples.mp h4).1 _ h5).mpr ⟨hk, mem_of_func hβ (hNN hk), mem_of_func hυ (hNN hk)⟩⟩
  · obtain ⟨hkN, h4, h5⟩ := (hm k hk b hb y hy).mp hkW
    obtain ⟨-, rfl⟩ := (pair_mem_func hβ).mp h4
    obtain ⟨-, rfl⟩ := (pair_mem_func hυ).mp h5
    obtain ⟨h6, h7, h8⟩ := h k hkN
    refine ⟨(mem_tuples.mp (apply_mem_codomain hβ (hNN hkN))).2, h6, fun z _ hz ↦ ?_⟩
    obtain rfl := (Z.pair_iff hk).mp hz
    exact ⟨h7, h8⟩
  · rw [hTm hi hx]
    refine and_congr_right fun _ ↦ and_congr_right fun _ ↦ forall_congr' fun hiv ↦ ⟨?_, ?_⟩
    · rintro ⟨k, hk, b, hb, y, hy, hkW, hxA, hxU⟩
      obtain ⟨hkN, h4, h5⟩ := (hm k hk b hb y hy).mp hkW
      obtain ⟨-, rfl⟩ := (pair_mem_func hβ).mp h4
      obtain ⟨-, rfl⟩ := (pair_mem_func hυ).mp h5
      have h6 := apply_mem_codomain hβ (hNN hkN)
      exact ⟨k, hkN, hxA, hxU _ (tuple_apply_mem h6 hiv) ((pair_mem_tuple h6).mpr ⟨hiv, rfl⟩)⟩
    · rintro ⟨k, hkN, hxA, hxU⟩
      have h6 := apply_mem_codomain hβ (hNN hkN)
      have h7 := apply_mem_codomain hυ (hNN hkN)
      exact ⟨k, hN'.1 hkN, _, (mem_tuples.mp h6).1, _, h7, (hm k (hN'.1 hkN) _
        (mem_tuples.mp h6).1 _ h7).mpr ⟨hkN, mem_of_func hβ (hNN hkN), mem_of_func hυ (hNN hkN)⟩,
          hxA, fun γ _ h ↦ ((pair_mem_tuple h6).mp h).2 ▸ hxU⟩

/-! ### Limits -/

theorem definable_limit (hζ : ζ ∈ V) (hv : v ∈ b3FinSubsetsIn V X) (hW : W ∈ V) :
    Definable1 V (Limit V X U A ζ v W) := by
  have hX := S.index_mem
  have h1 := aleph1In_mem (M := V)
  have h2 := boxes_mem (V := V) hX
  have h3 := fin_mem hX hv
  have h4 := tuples_mem hX h3
  have h5 := S.definable_within
  have h6 := S.closed_mem
  unfold Limit Chooses At
  zfdef [h5]

/-- A sequence of points in the boxes of a track has a cluster point, and this is a limit. -/
theorem exists_limit (Z : Heights V K ζ) (hv : v ∈ b3FinSubsetsIn V X) (hN : N ∈ V)
    (hNi : IsInfiniteSubOmega N) (hs : s ∈ V) (hsf : ZFSet.IsFunc N (tuples V X v) s)
    (h : ∀ k ∈ N, Chooses V A v (apply ζ k) (apply s k) ∧ ∃ b ∈ boxes V X, ∃ y ∈ aleph1In V,
      ZFSet.pair k (ZFSet.pair b y) ∈ W ∧ Within V X U (apply s k) ∅ b) :
    ∃ t ∈ tuples V X v, Limit V X U A ζ v W t ∧ ∀ o ∈ tuples V X v, Within V X U t ∅ o →
      ∀ n ∈ ZFSet.omega, ∃ k ∈ N, n ∈ k ∧ Within V X U (apply s k) ∅ o := by
  obtain ⟨t, ht, hc⟩ := S.cluster v hv N hN hNi s hs hsf
  refine ⟨t, ht, fun o ho hto n hn ↦ ?_, hc⟩
  obtain ⟨k, hk, hnk, hko⟩ := hc o ho hto n hn
  obtain ⟨h1, b, hb, y, hy, hW, h2⟩ := h k hk
  refine ⟨k, hNi.1 hk, hnk, b, hb, y, hy, hW, _, apply_mem_codomain hsf hk, hko, h2,
    fun z _ hz ↦ ?_⟩
  rwa [(Z.pair_iff (hNi.1 hk)).mp hz]

/-- Each track has a limit. -/
theorem exists_limit_track (Z : Heights V K ζ) (hv : v ∈ b3FinSubsetsIn V X) (hWV : W ∈ trips V X)
    (hW : Track V X U A K ζ v W) : ∃ t ∈ tuples V X v, Limit V X U A ζ v W t := by
  have hX := S.index_mem
  have h1 := aleph1In_mem (M := V)
  have h2 := boxes_mem (V := V) hX
  have hvV := fin_mem hX hv
  have h4 := tuples_mem hX hvV
  have h5 := S.definable_within
  have h6 := S.closed_mem
  have hζ := Z.mem
  have hWV' := ((mem_trips hX).mp hWV).1
  let N := ZFSet.sep (fun k ↦ ∃ b ∈ boxes V X, ∃ y ∈ aleph1In V, ZFSet.pair k (ZFSet.pair b y) ∈ W)
    ZFSet.omega
  have hN : N ∈ V := sep_mem_of_definable (by zfdef) omega_mem
  have hNi : IsInfiniteSubOmega N := ⟨ZFSet.sep_subset, fun n hn ↦
    let ⟨k, hk, hnk, h⟩ := hW.1 n hn
    ⟨k, ZFSet.mem_sep.mpr ⟨hk, h⟩, hnk⟩⟩
  obtain ⟨s, hs, hsf, hsP⟩ := exists_selector_of_definable hN h4 (P := fun k s ↦
    (∀ z ∈ aleph1In V, ZFSet.pair k z ∈ ζ → Chooses V A v z s) ∧ ∃ b ∈ boxes V X,
      ∃ y ∈ aleph1In V, ZFSet.pair k (ZFSet.pair b y) ∈ W ∧ Within V X U s ∅ b)
        (by unfold Chooses At; zfdef [h5]) fun k hkN ↦ by
    obtain ⟨hk, b, hb, y, hy, hkW⟩ := ZFSet.mem_sep.mp hkN
    obtain ⟨hbf, -, hbz⟩ := hW.2 k hk b hb y hy hkW
    have hbt := mem_tuples.mpr ⟨hb, hbf⟩
    obtain ⟨-, hbz⟩ := hbz _ (Z.aleph1 hk) ((Z.pair_iff hk).mpr rfl)
    obtain ⟨t, ht, htP⟩ := exists_tuple hX hv ((meets_iff hX hv hbt).mp hbz)
    refine ⟨t, ht, fun z _ hz ↦ ⟨(mem_tuples.mp ht).2, fun i hi x _ hx ↦ ?_⟩, b, hb, y, hy, hkW,
      (within_iff hX hv (fun _ h ↦ h) ht hbt).mpr fun i hi ↦ (htP i hi).2⟩
    rw [(Z.pair_iff hk).mp hz, ((pair_mem_tuple ht).mp hx).2]
    exact (htP i hi).1
  obtain ⟨t, ht, hl, -⟩ := S.exists_limit Z hv hN hNi hs hsf fun k hk ↦
    ⟨(hsP k hk).1 _ (Z.aleph1 (hNi.1 hk)) ((Z.pair_iff (hNi.1 hk)).mpr rfl), (hsP k hk).2⟩
  exact ⟨t, ht, hl⟩

/-- Limits belong to the closed sets with numbers in the submodel. -/
theorem limit_chooses (Z : Heights V K ζ) (hv : v ∈ b3FinSubsetsIn V X) (ht : t ∈ tuples V X v)
    (h : Limit V X U A ζ v W t) (hy : y ∈ aleph1In V) (hyK : y ∈ K) : Chooses V A v y t := by
  have hX := S.index_mem
  refine ⟨(mem_tuples.mp ht).2, fun i hi x hx hix ↦ ?_⟩
  obtain ⟨-, rfl⟩ := (pair_mem_tuple ht).mp hix
  by_contra hn
  have hiX := fin_sub hX hv hi
  obtain ⟨γ, hγ, hγx, hd⟩ := S.closed i hiX y hy _ hx hn
  obtain ⟨o, ho, hoP⟩ := exists_tuple hX hv (P := fun j β ↦ At U j β (apply t j) ∧
    (j = i → β = γ)) fun j hj ↦ by
      by_cases hji : j = i
      · subst hji
        exact ⟨γ, hγ, hγx, fun _ ↦ rfl⟩
      · obtain ⟨β, hβ, h⟩ := S.cover j (fin_sub hX hv hj) _ (tuple_apply_mem ht hj)
        exact ⟨β, hβ, h, fun h ↦ (hji h).elim⟩
  obtain ⟨n, hn, hlate⟩ := Z.late y hy hyK
  obtain ⟨k, hk, hnk, b, -, y', -, -, s, hs, hso, -, hsz⟩ := h o ho
    ((within_iff hX hv (fun _ h ↦ h) ht ho).mpr fun j hj ↦ (hoP j hj).1) n hn
  have h1 := (hsz _ (Z.aleph1 hk) ((Z.pair_iff hk).mpr rfl)).2 i hi _ (tuple_apply_mem hs hi)
    ((pair_mem_tuple hs).mpr ⟨hi, rfl⟩)
  have h2 := (within_iff hX hv (fun _ h ↦ h) hs ho).mp hso i hi
  rw [(hoP i hi).2 rfl] at h2
  exact hd _ (tuple_apply_mem hs hi) h2 (S.anti i hiX _ (Z.aleph1 hk) y (hlate k hk hnk) _
    (tuple_apply_mem hs hi) h1)

/-- **Boxes around a limit.** In each neighbourhood of a limit there are infinitely many boxes of
the submodel whose closures are contained in boxes of the track. -/
theorem exists_around (hK : Model V θ K) (hXK : X ∈ K) (hUK : U ∈ K) (hAK : A ∈ K)
    (Z : Heights V K ζ) (hv : v ∈ b3FinSubsetsIn V X) (hvK : v ⊆ K) (hWV : W ∈ trips V X)
    (hW : Track V X U A K ζ v W) (h : Limit V X U A ζ v W t) (ho : o ∈ tuples V X v)
    (hto : Within V X U t ∅ o) :
    ∃ N ∈ V, IsInfiniteSubOmega N ∧ ∃ β ∈ V, ZFSet.IsFunc N (tuples V X v) β ∧ ∃ υ ∈ V,
      ZFSet.IsFunc N (aleph1In V) υ ∧ ∀ k ∈ N, apply β k ∈ K ∧ apply υ k ∈ apply ζ k ∧
        Meets V X U A (apply ζ k) (apply β k) ∧ Inside V X U A (apply β k) (apply υ k) o ∧
          ∃ b ∈ tuples V X v, ∃ y ∈ aleph1In V, ZFSet.pair k (ZFSet.pair b y) ∈ W ∧
            y ⊆ apply υ k ∧ Inside V X U A (apply β k) (apply υ k) b := by
  have hX := S.index_mem
  have h1 := aleph1In_mem (M := V)
  have h2 := boxes_mem (V := V) hX
  have hvV := fin_mem hX hv
  have h4 := tuples_mem hX hvV
  have hζ := Z.mem
  have hKV := hK.elem.1
  have hoV := trans h4 ho
  have hWV' := ((mem_trips hX).mp hWV).1
  have hin := definable_inside S.toSpaces
  let R (k d y : ZFSet.{u}) : Prop := (∀ z ∈ aleph1In V, ZFSet.pair k z ∈ ζ → y ∈ z ∧
    Meets V X U A z d) ∧ d ∈ K ∧ Inside V X U A d y o ∧ ∃ b ∈ tuples V X v, ∃ y' ∈ aleph1In V,
      ZFSet.pair k (ZFSet.pair b y') ∈ W ∧ y' ⊆ y ∧ Inside V X U A d y b
  have hR : Definable3 V R := by unfold R; zfdef [hin, S.definable_meets]
  let N := ZFSet.sep (fun k ↦ ∃ d ∈ tuples V X v, ∃ y ∈ aleph1In V, R k d y) ZFSet.omega
  have hN : N ∈ V := sep_mem_of_definable (by zfdef [hR]) omega_mem
  have hNi : IsInfiniteSubOmega N := by
    refine ⟨ZFSet.sep_subset, fun n hn ↦ ?_⟩
    obtain ⟨k, hk, hnk, b, hb, y, hy, hkW, s, hs, hso, hsb, hsz⟩ := h o ho hto n hn
    obtain ⟨hbf, -, hbz⟩ := hW.2 k hk b hb y hy hkW
    have hbt := mem_tuples.mpr ⟨hb, hbf⟩
    have hz := Z.aleph1 hk
    have hkz := (Z.pair_iff hk).mpr rfl
    rw [within_iff hX hv (fun _ h ↦ h) hs ho] at hso
    rw [within_iff hX hv (fun _ h ↦ h) hs hbt] at hsb
    obtain ⟨d, hd, hdK, hdz, y', hy', hdo, hdb⟩ := S.exists_box_model hK hXK hUK hAK hv hvK hz
      (Z.model k hk) (Z.lim k hk) ho hbt fun i hi ↦ ⟨_, tuple_apply_mem hs hi, (hsz _ hz hkz).2 i hi
        _ (tuple_apply_mem hs hi) ((pair_mem_tuple hs).mpr ⟨hi, rfl⟩), hso i hi, hsb i hi⟩
    obtain ⟨m, hm, hym, hym'⟩ := exists_max_mem hz (hbz _ hz hkz).1 hy'
    have hm1 := isOrdinal_aleph1In.isTransitive.mem_trans hm hz
    have hy1 := isOrdinal_aleph1In.isTransitive.mem_trans hy' hz
    refine ⟨k, ZFSet.mem_sep.mpr ⟨hk, d, hd, m, hm1, fun z _ hkz ↦ ?_, hdK,
      S.inside_anti hm1 hy1 hym' hdo, b, hbt, y, hy, hkW, hym, S.inside_anti hm1 hy1 hym' hdb⟩,
        hnk⟩
    obtain rfl := (Z.pair_iff hk).mp hkz
    exact ⟨hm, hdz⟩
  obtain ⟨β, hβ, hβf, hβP⟩ := exists_selector_of_definable hN h4 (P := fun k d ↦
    ∃ y ∈ aleph1In V, R k d y) (by zfdef [hR]) fun k hk ↦ (ZFSet.mem_sep.mp hk).2
  obtain ⟨υ, hυ, hυf, hυP⟩ := exists_selector_of_definable hN h1 (P := fun k y ↦
    ∃ d ∈ tuples V X v, ZFSet.pair k d ∈ β ∧ R k d y) (by zfdef [hR]) fun k hk ↦ by
      obtain ⟨y, hy, h⟩ := hβP k hk
      exact ⟨y, hy, _, apply_mem_codomain hβf hk, mem_of_func hβf hk, h⟩
  refine ⟨N, hN, hNi, β, hβ, hβf, υ, hυ, hυf, fun k hk ↦ ?_⟩
  obtain ⟨d, -, hkd, h5, h6, h7, h8⟩ := hυP k hk
  obtain ⟨-, rfl⟩ := (pair_mem_func hβf).mp hkd
  obtain ⟨h9, h10⟩ := h5 _ (Z.aleph1 (hNi.1 hk)) ((Z.pair_iff (hNi.1 hk)).mpr rfl)
  exact ⟨h6, h9, h10, h7, h8⟩

end Tame

end TopologyByExample.Forcing.SpacePromise
