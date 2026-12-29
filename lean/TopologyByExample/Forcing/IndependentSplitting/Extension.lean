/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
public import TopologyByExample.Forcing.Cardinals.CountableFunctions
public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.IndependentSplitting.Covering
import TopologyByExample.Forcing.RandomSouslin.Unbounded
import TopologyByExample.Forcing.SouslinExtension.Basic

/-!
# Generic extensions given by tables, and finite supports

`IsGenExt N N' P R H` says that `H` is a filter on the preorder `R` of `P` which meets the dense
sets of the model `N`, and that each subset of a set of `N` in the larger model `N'` is given by a
table in `N`. Generic extensions, the successor steps of an iteration and the quotients by an
earlier stage have this form.

`HasSupports N P R σ` says that the conditions have finite supports in `ω₁`, and that conditions
with disjoint supports have a common extension.

* `IsGenExt.exists_works_of_supports`: the covering property holds in the extension for a set
  which is stationary in a suitable sense;
* `IsGenExt.mem_of_linked`: a set whose initial segments are decided by pairwise compatible
  conditions belongs to the smaller model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.IndependentSplitting

open Forcing Forcing.TransitiveModel CccPrecaliber
open TopologyByExample.Forcing (mem_aleph1In_trans)

variable {N N' : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel N']
  {P R σ Y S e h C x : ZFSet.{u}} {H : Set ZFSet.{u}}

/-- The filter `H` on the preorder `R` of `P` is generic over `N`, and the sets of countable
ordinals in `N'` are given by tables. -/
structure IsGenExt (N N' : Set ZFSet.{u}) [TransitiveModel N] [TransitiveModel N']
    (P R : ZFSet.{u}) (H : Set ZFSet.{u}) : Prop where
  subset_model : N ⊆ N'
  aleph1_eq : aleph1In N' = aleph1In N
  P_mem : P ∈ N
  R_mem : R ∈ N
  le_refl : ∀ p ∈ P, ZFSet.pair p p ∈ R
  le_trans : ∀ p ∈ P, ∀ q ∈ P, ∀ r ∈ P, ZFSet.pair p q ∈ R → ZFSet.pair q r ∈ R →
    ZFSet.pair p r ∈ R
  subset : ∀ p ∈ H, p ∈ P
  nonempty : H.Nonempty
  upward : ∀ p ∈ H, ∀ q ∈ P, ZFSet.pair p q ∈ R → q ∈ H
  directed : ∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, ZFSet.pair r p ∈ R ∧ ZFSet.pair r q ∈ R
  meets : ∀ D ∈ N, (∀ p ∈ P, ∃ q ∈ D, q ∈ P ∧ ZFSet.pair q p ∈ R) → ∃ p ∈ H, p ∈ D
  table : ∀ C ∈ N', ∃ Y ∈ N,
    (∀ p ∈ P, ∀ q ∈ P, ∀ i, ZFSet.pair q p ∈ R → ZFSet.pair p i ∈ Y → ZFSet.pair q i ∈ Y) ∧
      ∀ i ∈ aleph1In N, i ∈ C ↔ ∃ q ∈ H, ZFSet.pair q i ∈ Y

/-- The relation `Y` is a table for the set `C` of elements of `I`. -/
structure IsTable (P R : ZFSet.{u}) (H : Set ZFSet.{u}) (I C Y : ZFSet.{u}) : Prop where
  mono : ∀ p ∈ P, ∀ q ∈ P, ∀ i, ZFSet.pair q p ∈ R → ZFSet.pair p i ∈ Y → ZFSet.pair q i ∈ Y
  mem_iff : ∀ i ∈ I, i ∈ C ↔ ∃ q ∈ H, ZFSet.pair q i ∈ Y

/-- Clubs of a model are clubs of a larger model with the same `ω₁`. -/
theorem isClubIn_congr (h1 : aleph1In N' = aleph1In N) : IsClubIn N' C ↔ IsClubIn N C := by
  unfold IsClubIn IsClubInAt
  rw [h1]

/-- A set which contains a stationary set of a larger model is stationary. -/
theorem isStationaryIn_down (hN : N ⊆ N') (h1 : aleph1In N' = aleph1In N) {T : ZFSet.{u}}
    (hS : IsStationaryIn N' S) (hST : S ⊆ T) (hT : T ⊆ aleph1In N) : IsStationaryIn N T :=
  ⟨hT, fun C hC hCc ↦ let ⟨α, h2, h3⟩ := hS.2 C (hN hC) ((isClubIn_congr h1).mpr hCc)
    ⟨α, hST h2, h3⟩⟩

theorem fin_up (hN : N ⊆ N') {O A : ZFSet.{u}} (hO : O ∈ N) (hA : A ∈ finSubsetsIn N O) :
    A ∈ finSubsetsIn N' O :=
  mem_finSubsetsIn_of_finite (hN hO) (finite_of_mem_finSubsetsIn hO hA)
    (subset_of_mem_finSubsetsIn hO hA)

theorem fin_down (hN : N ⊆ N') {O A : ZFSet.{u}} (hO : O ∈ N) (hA : A ∈ finSubsetsIn N' O) :
    A ∈ finSubsetsIn N O :=
  mem_finSubsetsIn_of_finite hO (finite_of_mem_finSubsetsIn (hN hO) hA)
    (subset_of_mem_finSubsetsIn (hN hO) hA)

namespace IsGenExt

/-- Generic extensions by a poset with the same `ω₁`. -/
theorem of_isGeneric {M : CTM.{u}} {Q : ForcingPoset M.carrier} (hG : IsGeneric Q H)
    (h1 : aleph1In (M.extend Q hG).carrier = aleph1In M.carrier) :
    IsGenExt M.carrier (M.extend Q hG).carrier Q.P Q.le H where
  subset_model := subset_genericExtension _ hG.one_mem
  aleph1_eq := h1
  P_mem := Q.P_mem
  R_mem := Q.le_mem
  le_refl := Q.le_refl
  le_trans _ _ _ _ _ _ h h' := Q.le_trans h h'
  subset _ h := hG.subset h
  nonempty := ⟨_, hG.one_mem⟩
  upward _ hp _ hq h := hG.upward hp hq h
  directed _ hp _ hq := hG.directed hp hq
  meets D hD h := by
    obtain ⟨p, hp, hpD, -⟩ := hG.meets_definable_denseBelow hG.one_mem (Q := (· ∈ D)) (by tvdef)
      fun q hq _ ↦ let ⟨r, hr, hrP, hrq⟩ := h q hq; ⟨r, hrP, hrq, hr⟩
    exact ⟨p, hp, hpD⟩
  table C hC := by
    obtain ⟨E, hE, hm, h⟩ := exists_decisions M Q hG hC aleph1In_mem
    exact ⟨E, hE, fun p _ q _ i ↦ hm p q i, h⟩

theorem exists_table (hX : IsGenExt N N' P R H) {C : ZFSet.{u}} (hC : C ∈ N') :
    ∃ Y ∈ N, IsTable P R H (aleph1In N) C Y :=
  let ⟨Y, h1, h2, h3⟩ := hX.table C hC; ⟨Y, h1, h2, h3⟩

/-- There are tables for the subsets of each set of size at most `ℵ₁`. -/
theorem exists_table_of_injection (hX : IsGenExt N N' P R H) {I C : ZFSet.{u}} (hI : I ∈ N)
    (hc : HasInjectionIn N I (aleph1In N)) (hC : C ∈ N') : ∃ Y ∈ N, IsTable P R H I C Y := by
  obtain ⟨b, hb, hbf, hbi⟩ := hc
  have hO := aleph1In_mem (M := N)
  have hP := hX.P_mem
  have hN := hX.subset_model
  have hb' := hN hb
  have hI' := hN hI
  have hbF := isFunction_of_isFunc hbf
  have hbm {i ξ : ZFSet.{u}} (h : ZFSet.pair i ξ ∈ b) := ZFSet.pair_mem_prod.mp (hbf.1 h)
  obtain ⟨Z, hZ, hT⟩ := hX.exists_table (C := ZFSet.sep (fun ξ ↦ ∃ i ∈ I, i ∈ C ∧
    ZFSet.pair i ξ ∈ b) (aleph1In N)) (sep_mem_of_definable (by tvdef) (hN hO))
  have hm {q i : ZFSet.{u}} : ZFSet.pair q i ∈ ZFSet.pairSep (fun q i ↦ ∃ ξ ∈ aleph1In N,
      ZFSet.pair i ξ ∈ b ∧ ZFSet.pair q ξ ∈ Z) P I ↔ q ∈ P ∧ i ∈ I ∧ ∃ ξ ∈ aleph1In N,
        ZFSet.pair i ξ ∈ b ∧ ZFSet.pair q ξ ∈ Z := pair_mem_pairSep
  refine ⟨_, pairSep_mem (P := fun q i ↦ ∃ ξ ∈ aleph1In N, ZFSet.pair i ξ ∈ b ∧
    ZFSet.pair q ξ ∈ Z) (by tvdef) hP hI, fun p hp q hq i h1 h2 ↦ ?_, fun i hi ↦ ?_⟩
  · obtain ⟨-, hi, ξ, hξ, h3, h4⟩ := hm.mp h2
    exact hm.mpr ⟨hq, hi, ξ, hξ, h3, hT.mono p hp q hq ξ h1 h4⟩
  · obtain ⟨ξ, hξ, -⟩ := hbf.2 i hi
    have hξO := (hbm hξ).2
    have h1 := hT.mem_iff ξ hξO
    rw [ZFSet.mem_sep, and_iff_right hξO] at h1
    constructor
    · intro h
      obtain ⟨q, hq, h2⟩ := h1.mp ⟨i, hi, h, hξ⟩
      exact ⟨q, hq, hm.mpr ⟨hX.subset q hq, hi, ξ, hξO, hξ, h2⟩⟩
    · rintro ⟨q, hq, h⟩
      obtain ⟨-, -, ζ, -, h2, h3⟩ := hm.mp h
      obtain rfl := hbF.2 _ _ _ hξ h2
      obtain ⟨j, hj, hjC, h4⟩ := h1.mpr ⟨q, hq, h3⟩
      exact hbi i hi j hj ξ hξO hξ h4 ▸ hjC

/-- The filter meets each set which is dense below one of its members. -/
theorem meets_below (hX : IsGenExt N N' P R H) {Φ : ZFSet.{u} → Prop} (hΦ : Definable1 N Φ)
    {p : ZFSet.{u}} (hp : p ∈ H)
    (hd : ∀ q ∈ P, ZFSet.pair q p ∈ R → ∃ r ∈ P, ZFSet.pair r q ∈ R ∧ Φ r) :
    ∃ q ∈ H, ZFSet.pair q p ∈ R ∧ Φ q := by
  have hP := hX.P_mem
  have hR := hX.R_mem
  have hpP := hX.subset p hp
  have hpN := trans hP hpP
  obtain ⟨q, hq, hqD⟩ := hX.meets (ZFSet.sep (fun q ↦ (ZFSet.pair q p ∈ R ∧ Φ q) ∨
    ∀ r ∈ P, ZFSet.pair r q ∈ R → ZFSet.pair r p ∉ R) P)
    (sep_mem_of_definable (by tvdef [hΦ]) hP) fun q hq ↦ by
      by_cases h : ∃ r ∈ P, ZFSet.pair r q ∈ R ∧ ZFSet.pair r p ∈ R
      · obtain ⟨r, hr, h1, h2⟩ := h
        obtain ⟨s, hs, h3, h4⟩ := hd r hr h2
        exact ⟨s, ZFSet.mem_sep.mpr ⟨hs, .inl ⟨hX.le_trans s hs r hr p hpP h3 h2, h4⟩⟩, hs,
          hX.le_trans s hs r hr q hq h3 h1⟩
      · push Not at h
        exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, .inr h⟩, hq, hX.le_refl q hq⟩
  rcases (ZFSet.mem_sep.mp hqD).2 with h | h
  · exact ⟨q, hq, h⟩
  · obtain ⟨r, hr, h1, h2⟩ := hX.directed p hp q hq
    exact (h r (hX.subset r hr) h2 h1).elim

/-- The filter meets each dense set. -/
theorem meets_dense (hX : IsGenExt N N' P R H) {Φ : ZFSet.{u} → Prop} (hΦ : Definable1 N Φ)
    (hd : ∀ q ∈ P, ∃ r ∈ P, ZFSet.pair r q ∈ R ∧ Φ r) : ∃ q ∈ H, Φ q := by
  obtain ⟨p, hp⟩ := hX.nonempty
  obtain ⟨q, h1, -, h2⟩ := hX.meets_below hΦ hp fun q hq _ ↦ hd q hq
  exact ⟨q, h1, h2⟩

/-- A definable property which never holds in the generic filter fails below some condition
of the filter. -/
theorem exists_avoiding
    (hX : IsGenExt N N' P R H) {Φ : ZFSet.{u} → Prop} (hΦ : Definable1 N Φ)
    (h : ∀ p ∈ H, ¬ Φ p) : ∃ p ∈ H, ∀ q ∈ P, ZFSet.pair q p ∈ R → ¬ Φ q := by
  have hP := hX.P_mem
  have hR := hX.R_mem
  obtain ⟨p, hp, hd⟩ := hX.meets_dense (Φ := fun p ↦ Φ p ∨ ∀ q ∈ P, ZFSet.pair q p ∈ R → ¬ Φ q)
    (by tvdef [hΦ]) fun p hp ↦ by
      by_cases hd : ∃ q ∈ P, ZFSet.pair q p ∈ R ∧ Φ q
      · obtain ⟨q, hq, hqp, hqΦ⟩ := hd
        exact ⟨q, hq, hqp, .inl hqΦ⟩
      · exact ⟨p, hp, hX.le_refl p hp, .inr fun q hq hqp hqΦ ↦ hd ⟨q, hq, hqp, hqΦ⟩⟩
  exact ⟨p, hp, hd.resolve_left (h p hp)⟩

/-- A finite set works for `S` in the extension if densely many conditions provide the required
finite subsets of `S`. -/
theorem works_of_dense (hX : IsGenExt N N' P R H) (hi : IsIndexing (aleph1In N) e)
    {F : ZFSet.{u}} {Φ : ZFSet.{u} → ZFSet.{u} → Prop} (hΦ : Definable2 N Φ) {p : ZFSet.{u}}
    (hp : p ∈ H) (hd : ∀ β ∈ aleph1In N, ∀ q ∈ P, ZFSet.pair q p ∈ R →
      ∃ r ∈ P, ZFSet.pair r q ∈ R ∧ Φ r β)
    (hH : ∀ β ∈ aleph1In N, ∀ r ∈ H, Φ r β → ∃ T ∈ finSubsetsIn N (aleph1In N), T ⊆ S ∧
      CoversBy (aleph1In N) e h F T β) : Works N' e h S F := by
  rw [works_iff (hX.aleph1_eq ▸ hi), hX.aleph1_eq]
  intro β hβ
  have hβN := trans aleph1In_mem hβ
  obtain ⟨r, hr, -, h1⟩ := hX.meets_below (Φ := fun r ↦ Φ r β) (by tvdef [hΦ]) hp (hd β hβ)
  obtain ⟨T, h2, h3⟩ := hH β hβ r hr h1
  exact ⟨T, fin_up hX.subset_model aleph1In_mem h2, h3⟩

end IsGenExt

/-! ### Conditions which decide initial segments -/

/-- The condition `p` forces `η` into the set with table `Y`. -/
def Puts (P R Y p η : ZFSet.{u}) : Prop :=
  ∀ q ∈ P, ZFSet.pair q p ∈ R → ∃ r ∈ P, ZFSet.pair r q ∈ R ∧ ZFSet.pair r η ∈ Y

/-- The condition `p` decides which elements of `γ` belong to the set with table `Y`. -/
def DecidesBelow (P R Y p γ : ZFSet.{u}) : Prop :=
  ∀ η ∈ γ, Puts P R Y p η ∨ ∀ q ∈ P, ZFSet.pair q p ∈ R → ZFSet.pair q η ∉ Y

theorem definable_puts (hP : P ∈ N) (hR : R ∈ N) (hY : Y ∈ N) : Definable2 N (Puts P R Y) := by
  unfold Puts
  tvdef

theorem definable_decidesBelow (hP : P ∈ N) (hR : R ∈ N) (hY : Y ∈ N) :
    Definable2 N (DecidesBelow P R Y) := by
  unfold DecidesBelow Puts
  tvdef

namespace IsGenExt

variable {I p η γ : ZFSet.{u}}

theorem mem_of_puts (hX : IsGenExt N N' P R H) (hY : Y ∈ N) (hT : IsTable P R H I x Y)
    (hη : η ∈ I) (hηN : η ∈ N) (hp : p ∈ H) (h : Puts P R Y p η) : η ∈ x := by
  obtain ⟨q, hq, -, h1⟩ := hX.meets_below (Φ := fun q ↦ ZFSet.pair q η ∈ Y) (by tvdef) hp h
  exact (hT.mem_iff η hη).mpr ⟨q, hq, h1⟩

theorem puts_iff (hX : IsGenExt N N' P R H) (hY : Y ∈ N) (hT : IsTable P R H I x Y)
    (hη : η ∈ I) (hηN : η ∈ N) (hp : p ∈ H) (hs : DecidesBelow P R Y p γ) (hηγ : η ∈ γ) :
    Puts P R Y p η ↔ η ∈ x := by
  refine ⟨hX.mem_of_puts hY hT hη hηN hp, fun h ↦ (hs η hηγ).resolve_right fun hn ↦ ?_⟩
  obtain ⟨q, hq, hqY⟩ := (hT.mem_iff η hη).mp h
  obtain ⟨r, hr, h1, h2⟩ := hX.directed p hp q hq
  have h3 := hX.subset
  exact hn r (h3 r hr) h1 (hT.mono q (h3 q hq) r (h3 r hr) η h2 hqY)

/-- If an initial segment of `x` belongs to the smaller model, then some condition of the filter
decides it. -/
theorem exists_decidesBelow (hX : IsGenExt N N' P R H) (hY : Y ∈ N) (hT : IsTable P R H I x Y)
    (hγI : γ ⊆ I) {w : ZFSet.{u}} (hw : w ∈ N) (hγ : γ ∈ N) (hwx : ∀ η ∈ γ, η ∈ w ↔ η ∈ x) :
    ∃ p ∈ H, DecidesBelow P R Y p γ := by
  have hP := hX.P_mem
  have hR := hX.R_mem
  have hput := definable_puts hP hR hY
  have hset := definable_decidesBelow hP hR hY
  obtain ⟨p, hp, h | h | h⟩ := hX.meets_dense (Φ := fun p ↦ DecidesBelow P R Y p γ ∨
    (∃ η ∈ γ, η ∈ w ∧ ∀ q ∈ P, ZFSet.pair q p ∈ R → ZFSet.pair q η ∉ Y) ∨
      ∃ η ∈ γ, η ∉ w ∧ ZFSet.pair p η ∈ Y) (by tvdef [hput, hset]) fun p hp ↦ by
    by_cases h1 : ∃ q ∈ P, ZFSet.pair q p ∈ R ∧ ∃ η ∈ γ, η ∉ w ∧ ZFSet.pair q η ∈ Y
    · obtain ⟨q, hq, hqp, h⟩ := h1
      exact ⟨q, hq, hqp, .inr (.inr h)⟩
    push Not at h1
    by_cases h2 : ∃ η ∈ γ, η ∈ w ∧ ¬ Puts P R Y p η
    · obtain ⟨η, hη, hηw, h⟩ := h2
      unfold Puts at h
      push Not at h
      obtain ⟨q, hq, hqp, h⟩ := h
      exact ⟨q, hq, hqp, .inr (.inl ⟨η, hη, hηw, h⟩)⟩
    push Not at h2
    refine ⟨p, hp, hX.le_refl p hp, .inl fun η hη ↦ ?_⟩
    by_cases hηw : η ∈ w
    · exact .inl (h2 η hη hηw)
    · exact .inr fun q hq hqp ↦ h1 q hq hqp η hη hηw
  · exact ⟨p, hp, h⟩
  · obtain ⟨η, hη, hηw, h⟩ := h
    obtain ⟨q, hq, hqY⟩ := (hT.mem_iff η (hγI hη)).mp ((hwx η hη).mp hηw)
    obtain ⟨r, hr, h1, h2⟩ := hX.directed p hp q hq
    have h3 := hX.subset
    exact (h r (h3 r hr) h1 (hT.mono q (h3 q hq) r (h3 r hr) η h2 hqY)).elim
  · obtain ⟨η, hη, hηw, h⟩ := h
    exact (hηw ((hwx η hη).mpr ((hT.mem_iff η (hγI hη)).mpr ⟨p, hp, h⟩))).elim

/-- Let `Z` be a set of pairwise compatible conditions. If each initial segment of `x` is decided
by some member of `Z` in the filter, then `x` belongs to the smaller model. -/
theorem mem_of_linked (hX : IsGenExt N N' P R H) (hY : Y ∈ N)
    (hT : IsTable P R H (aleph1In N) x Y) (hx : x ⊆ aleph1In N) {Z : ZFSet.{u}} (hZ : Z ∈ N)
    (hZP : Z ⊆ P) (hc : ∀ p ∈ Z, ∀ q ∈ Z, ∃ r ∈ P, ZFSet.pair r p ∈ R ∧ ZFSet.pair r q ∈ R)
    (h : ∀ η ∈ aleph1In N, ∃ γ ∈ aleph1In N, η ∈ γ ∧ ∃ p ∈ H, p ∈ Z ∧ DecidesBelow P R Y p γ) :
    x ∈ N := by
  have hP := hX.P_mem
  have hR := hX.R_mem
  have hO := aleph1In_mem (M := N)
  have hput := definable_puts hP hR hY
  have hset := definable_decidesBelow hP hR hY
  suffices hxe : x = ZFSet.sep (fun η ↦ ∃ p ∈ Z, Puts P R Y p η) (aleph1In N) from
    hxe ▸ sep_mem_of_definable (by tvdef [hput]) hO
  ext η
  constructor
  · intro hη
    obtain ⟨γ, hγ, hηγ, p, hp, hpZ, hs⟩ := h η (hx hη)
    exact ZFSet.mem_sep.mpr ⟨hx hη, p, hpZ,
      (hX.puts_iff hY hT (hx hη) (trans hO (hx hη)) hp hs hηγ).mpr hη⟩
  · intro hη
    obtain ⟨hη, q, hq, hqη⟩ := ZFSet.mem_sep.mp hη
    obtain ⟨γ, hγ, hηγ, p, hp, hpZ, hs⟩ := h η hη
    refine hX.mem_of_puts hY hT hη (trans hO hη) hp ((hs η hηγ).resolve_right fun hn ↦ ?_)
    obtain ⟨r, hr, h1, h2⟩ := hc p hpZ q hq
    obtain ⟨s, hs, h3, h4⟩ := hqη r hr h2
    exact hn s hs (hX.le_trans s hs r hr p (hZP hpZ) h3 h1) h4

/-- A generic extension by a σ-centred preorder adds no subset of `ω₁` all of whose initial
segments belong to the smaller model. -/
theorem mem_of_centred (hX : IsGenExt N N' P R H) {c : ZFSet.{u}} (hc : c ∈ N)
    (hcP : ∀ p ∈ P, ∃ n ∈ (ZFSet.omega : ZFSet.{u}), ZFSet.pair n p ∈ c)
    (hcc : ∀ n ∈ (ZFSet.omega : ZFSet.{u}), ∀ p ∈ P, ∀ q ∈ P, ZFSet.pair n p ∈ c →
      ZFSet.pair n q ∈ c → ∃ r ∈ P, ZFSet.pair r p ∈ R ∧ ZFSet.pair r q ∈ R)
    (hH : ∃ G ∈ N', ∀ p, p ∈ G ↔ p ∈ H) (hxN : x ∈ N') (hx : x ⊆ aleph1In N)
    (hγ : ∀ γ ∈ aleph1In N, ∃ w ∈ N, ∀ η ∈ γ, η ∈ w ↔ η ∈ x) : x ∈ N := by
  have hP := hX.P_mem
  have hR := hX.R_mem
  have hO := aleph1In_mem (M := N)
  have hN := hX.subset_model
  obtain ⟨Y, hY, hT⟩ := hX.exists_table hxN
  obtain ⟨G, hG, hGm⟩ := hH
  have hset := definable_decidesBelow (hN hP) (hN hR) (hN hY)
  have hcN := hN hc
  have hwN := omega_mem (M := N')
  obtain ⟨n, hn, hs⟩ := (isStationaryIn_aleph1 (M := N')).press_countable aleph1In_mem hwN
    isCountableIn_omega (R := fun n γ ↦ ∃ p ∈ G, ZFSet.pair n p ∈ c ∧ DecidesBelow P R Y p γ)
    (by tvdef [hset]) fun γ h1 ↦ by
      rw [hX.aleph1_eq] at h1
      obtain ⟨w, hw, hwx⟩ := hγ γ h1
      obtain ⟨p, hp, hs⟩ := hX.exists_decidesBelow hY hT
        (fun η hη ↦ mem_aleph1_trans hη h1) hw (trans hO h1) hwx
      obtain ⟨n, hn, h2⟩ := hcP p (hX.subset p hp)
      exact ⟨n, hn, p, (hGm p).mpr hp, h2, hs⟩
  have hnN := trans (omega_mem (M := N)) hn
  refine hX.mem_of_linked hY hT hx (Z := ZFSet.sep (fun p ↦ ZFSet.pair n p ∈ c) P)
    (sep_mem_of_definable (by tvdef) hP) ZFSet.sep_subset (fun p hp q hq ↦ ?_) fun η hη ↦ ?_
  · obtain ⟨h1, h2⟩ := ZFSet.mem_sep.mp hp
    obtain ⟨h3, h4⟩ := ZFSet.mem_sep.mp hq
    exact hcc n hn p h1 q h3 h2 h4
  · obtain ⟨h1, h2⟩ := isClubIn_above (M := N') (hX.aleph1_eq.symm ▸ hη)
    obtain ⟨γ, h3, h4⟩ := hs.2 _ h1 h2
    obtain ⟨h3, p, hp, hpn, hps⟩ := ZFSet.mem_sep.mp h3
    have hp := (hGm p).mp hp
    exact ⟨γ, hX.aleph1_eq ▸ h3, (ZFSet.mem_sep.mp h4).2, p, hp,
      ZFSet.mem_sep.mpr ⟨hX.subset p hp, hpn⟩, hps⟩

end IsGenExt

/-! ### Finite supports -/

/-- The conditions have finite supports in `ω₁`, given by `σ`, and conditions with disjoint
supports have a common extension without further support. -/
structure HasSupports (N : Set ZFSet.{u}) [TransitiveModel N] (P R σ : ZFSet.{u}) : Prop where
  mem : σ ∈ N
  fin : ∀ p ∈ P, {η | ZFSet.pair p η ∈ σ}.Finite
  sub : ∀ p ∈ P, ∀ η, ZFSet.pair p η ∈ σ → η ∈ aleph1In N
  amalg : ∀ p ∈ P, ∀ q ∈ P, (∀ η, ZFSet.pair p η ∈ σ → ZFSet.pair q η ∉ σ) →
    ∃ r ∈ P, ZFSet.pair r p ∈ R ∧ ZFSet.pair r q ∈ R ∧
      ∀ η, ZFSet.pair r η ∈ σ → ZFSet.pair p η ∈ σ ∨ ZFSet.pair q η ∈ σ

/-- The conditions `f γ` for `γ` in the stationary set `T` have supports which begin at `γ` and
end below the next member of `T`. -/
structure Spread (N : Set ZFSet.{u}) [TransitiveModel N] (P σ T f : ZFSet.{u}) : Prop where
  mem : T ∈ N
  stat : IsStationaryIn N T
  fun_mem : f ∈ N
  apply_mem : ∀ γ ∈ T, apply f γ ∈ P
  pair_iff : ∀ γ ∈ T, ∀ p, ZFSet.pair γ p ∈ f ↔ p = apply f γ
  above : ∀ γ ∈ T, ∀ η ∈ γ, ZFSet.pair (apply f γ) η ∉ σ
  below : ∀ γ ∈ T, ∀ δ ∈ T, γ ∈ δ → ∀ η, ZFSet.pair (apply f γ) η ∈ σ → η ∈ δ

/-- A finite set of countable ordinals is bounded. -/
theorem exists_finite_bound {s : Set ZFSet.{u}} (hs : s.Finite) (h : ∀ x ∈ s, x ∈ aleph1In N) :
    ∃ α ∈ aleph1In N, ∀ x ∈ s, x ∈ α :=
  exists_aleph1In_above_finite hs h

namespace HasSupports

variable {T f : ZFSet.{u}}

/-- Supports are bounded. -/
theorem exists_bound (hs : HasSupports N P R σ) {p : ZFSet.{u}} (hp : p ∈ P) :
    ∃ α ∈ aleph1In N, ∀ η, ZFSet.pair p η ∈ σ → η ∈ α :=
  exists_aleph1In_above_finite (hs.fin p hp) (hs.sub p hp)

/-- Conditions with a definable property whose supports begin late can be spread out. -/
theorem exists_spread (hs : HasSupports N P R σ) (hP : P ∈ N)
    {Φ : ZFSet.{u} → ZFSet.{u} → Prop} (hΦ : Definable2 N Φ)
    (hS : IsStationaryIn N (ZFSet.sep (fun γ ↦ ∃ p ∈ P, Φ p γ ∧ ∀ η ∈ γ, ZFSet.pair p η ∉ σ)
      (aleph1In N))) :
    ∃ T f, Spread N P σ T f ∧ ∀ γ ∈ T, Φ (apply f γ) γ := by
  have hO := aleph1In_mem (M := N)
  have hσ := hs.mem
  let S := ZFSet.sep (fun γ ↦ ∃ p ∈ P, Φ p γ ∧ ∀ η ∈ γ, ZFSet.pair p η ∉ σ) (aleph1In N)
  have hSM : S ∈ N := sep_mem_of_definable (by tvdef [hΦ]) hO
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable (M := N) (I := S) (B := P)
    (P := fun γ p ↦ Φ p γ ∧ ∀ η ∈ γ, ZFSet.pair p η ∉ σ) hSM hP (by tvdef [hΦ])
    fun γ hγ ↦ (ZFSet.mem_sep.mp hγ).2
  have hgF := isFunction_of_isFunc hgf
  obtain ⟨C, hC, hCc, hCm⟩ := exists_club_closed (M := N) (R := fun γ β ↦ ∀ p ∈ P,
    ZFSet.pair γ p ∈ g → ∀ η ∈ aleph1In N, ZFSet.pair p η ∈ σ → η ∈ β) (by tvdef)
    fun γ hγ ↦ by
      by_cases h : γ ∈ S
      · obtain ⟨α, hα, hb⟩ := hs.exists_bound (apply_mem_codomain hgf h)
        exact ⟨α, hα, fun p _ hp η _ hη ↦ hb η ((apply_eq_of_mem hgF hp).symm ▸ hη)⟩
      · exact ⟨∅, zero_mem_aleph1, fun p _ hp ↦ (h (ZFSet.pair_mem_prod.mp (hgf.1 hp)).1).elim⟩
  have hTS {γ : ZFSet.{u}} (h : γ ∈ S ∩ C) := (ZFSet.mem_inter.mp h).1
  have hgp {γ : ZFSet.{u}} (h : γ ∈ S ∩ C) : ZFSet.pair γ (apply g γ) ∈ g :=
    pair_apply_mem hgF ((dom_eq_of_isFunc hgf).symm ▸ hTS h)
  refine ⟨S ∩ C, g, ⟨inter_mem hSM hC, hS.inter_club hC hCc, hg,
    fun γ h ↦ apply_mem_codomain hgf (hTS h), fun γ h p ↦
      ⟨fun h' ↦ (apply_eq_of_mem hgF h').symm, fun h' ↦ h' ▸ hgp h⟩,
    fun γ h ↦ (hgs γ (hTS h)).2, fun γ h δ h' hlt η hη ↦ ?_⟩, fun γ h ↦ (hgs γ (hTS h)).1⟩
  have hδ := hS.1 (hTS h')
  have hpP := apply_mem_codomain hgf (hTS h)
  obtain ⟨β, hβ, -, β', hβ', hb⟩ := (hCm δ (ZFSet.mem_inter.mp h').2).2 γ hlt
  exact mem_aleph1In_trans hδ (hb _ hpP (hgp h) η (hs.sub _ hpP η hη) hη)
    (mem_aleph1In_trans hδ hβ' hβ)

/-- A condition whose support ends below finitely many members of a spread has a common extension
with the corresponding conditions. -/
theorem exists_amalg (hs : HasSupports N P R σ) (hX : IsGenExt N N' P R H)
    (hf : Spread N P σ T f) {q : ZFSet.{u}} (hq : q ∈ P) {A : Set ZFSet.{u}} (hA : A.Finite)
    (hAT : ∀ γ ∈ A, γ ∈ T ∧ ∀ η, ZFSet.pair q η ∈ σ → η ∈ γ) :
    ∃ r ∈ P, ZFSet.pair r q ∈ R ∧ ∀ γ ∈ A, ZFSet.pair r (apply f γ) ∈ R := by
  suffices h : ∃ r ∈ P, ZFSet.pair r q ∈ R ∧ (∀ γ ∈ A, ZFSet.pair r (apply f γ) ∈ R) ∧
      ∀ η, ZFSet.pair r η ∈ σ → ZFSet.pair q η ∈ σ ∨ ∃ γ ∈ A, ZFSet.pair (apply f γ) η ∈ σ from
    let ⟨r, h1, h2, h3, _⟩ := h; ⟨r, h1, h2, h3⟩
  induction A, hA using Set.Finite.induction_on with
  | empty => exact ⟨q, hq, hX.le_refl q hq, fun _ h ↦ h.elim, fun η h ↦ .inl h⟩
  | @insert a A ha _ ih =>
    obtain ⟨r, hr, h1, h2, h3⟩ := ih fun γ hγ ↦ hAT γ (.inr hγ)
    obtain ⟨haT, haq⟩ := hAT a (.inl rfl)
    have hfa := hf.apply_mem a haT
    obtain ⟨s, hs', h4, h5, h6⟩ := hs.amalg r hr _ hfa fun η hη hηa ↦ by
      rcases h3 η hη with h | ⟨γ, hγ, h⟩
      · exact hf.above a haT η (haq η h) hηa
      · have hγT := (hAT γ (.inr hγ)).1
        rcases lt_trichotomy_aleph1 (hf.stat.1 hγT) (hf.stat.1 haT) with h7 | rfl | h7
        · exact hf.above a haT η (hf.below γ hγT a haT h7 η h) hηa
        · exact ha hγ
        · exact hf.above γ hγT η (hf.below a haT γ hγT h7 η hηa) h
    have hle {t : ZFSet.{u}} (ht : t ∈ P) (h : ZFSet.pair r t ∈ R) : ZFSet.pair s t ∈ R :=
      hX.le_trans s hs' r hr t ht h4 h
    refine ⟨s, hs', hle hq h1, fun γ hγ ↦ ?_, fun η hη ↦ ?_⟩
    · rcases hγ with rfl | hγ
      · exact h5
      · exact hle (hf.apply_mem γ (hAT γ (.inr hγ)).1) (h2 γ hγ)
    · rcases h6 η hη with h | h
      · exact (h3 η h).imp_right fun ⟨γ, h7, h8⟩ ↦ ⟨γ, .inr h7, h8⟩
      · exact .inr ⟨a, .inl rfl, h⟩

/-- Any two members of a spread are compatible. -/
theorem compat (hs : HasSupports N P R σ) (hX : IsGenExt N N' P R H) (hf : Spread N P σ T f)
    {γ δ : ZFSet.{u}} (hγ : γ ∈ T) (hδ : δ ∈ T) :
    ∃ r ∈ P, ZFSet.pair r (apply f γ) ∈ R ∧ ZFSet.pair r (apply f δ) ∈ R := by
  have h1 {γ δ : ZFSet.{u}} (hγ : γ ∈ T) (hδ : δ ∈ T) (h : γ ∈ δ) :
      ∃ r ∈ P, ZFSet.pair r (apply f γ) ∈ R ∧ ZFSet.pair r (apply f δ) ∈ R := by
    obtain ⟨r, h1, h2, h3⟩ := hs.exists_amalg hX hf (hf.apply_mem γ hγ) (Set.finite_singleton δ)
      fun x hx ↦ (Set.mem_singleton_iff.mp hx).symm ▸ ⟨hδ, hf.below γ hγ δ hδ h⟩
    exact ⟨r, h1, h2, h3 δ rfl⟩
  rcases lt_trichotomy_aleph1 (hf.stat.1 hγ) (hf.stat.1 hδ) with h | rfl | h
  · exact h1 hγ hδ h
  · have := hf.apply_mem γ hγ
    exact ⟨_, this, hX.le_refl _ this, hX.le_refl _ this⟩
  · obtain ⟨r, h2, h3, h4⟩ := h1 hδ hγ h
    exact ⟨r, h2, h4, h3⟩

/-- The filter contains arbitrarily late members of a spread. -/
theorem exists_late (hs : HasSupports N P R σ) (hX : IsGenExt N N' P R H)
    (hf : Spread N P σ T f) {η : ZFSet.{u}} (hη : η ∈ aleph1In N) :
    ∃ γ ∈ T, η ∈ γ ∧ apply f γ ∈ H := by
  have hP := hX.P_mem
  have hR := hX.R_mem
  have hTN := hf.mem
  have hfN := hf.fun_mem
  have hηN := trans aleph1In_mem hη
  obtain ⟨q, hq, γ, hγ, hηγ, p, hp, h1, h2⟩ := hX.meets_dense (Φ := fun q ↦ ∃ γ ∈ T, η ∈ γ ∧
    ∃ p ∈ P, ZFSet.pair γ p ∈ f ∧ ZFSet.pair q p ∈ R) (by tvdef) fun q hq ↦ by
      obtain ⟨α, hα, hb⟩ := hs.exists_bound hq
      obtain ⟨β, hβ, hβb⟩ := exists_aleph1In_above_finite ((Set.finite_singleton α).insert η)
        fun x hx ↦ by rcases hx with rfl | rfl <;> assumption
      obtain ⟨h1, h2⟩ := isClubIn_above hβ
      obtain ⟨γ, hγ, h⟩ := hf.stat.2 _ h1 h2
      have h := (ZFSet.mem_sep.mp h).2
      have hγ1 := hf.stat.1 hγ
      have hαγ : α ∈ γ ∧ η ∈ γ := ⟨mem_aleph1In_trans hγ1 (hβb α (.inr rfl)) h,
        mem_aleph1In_trans hγ1 (hβb η (.inl rfl)) h⟩
      obtain ⟨r, hr, h3, h4⟩ := hs.exists_amalg hX hf hq (Set.finite_singleton γ)
        fun x hx ↦ (Set.mem_singleton_iff.mp hx).symm ▸
          ⟨hγ, fun η hη ↦ mem_aleph1In_trans hγ1 (hb η hη) hαγ.1⟩
      exact ⟨r, hr, h3, γ, hγ, hαγ.2, _, hf.apply_mem γ hγ, (hf.pair_iff γ hγ _).mpr rfl, h4 γ rfl⟩
  exact ⟨γ, hγ, hηγ, (hf.pair_iff γ hγ p).mp h1 ▸ hX.upward q hq p hp h2⟩

end HasSupports

namespace IsGenExt

/-- If conditions with late supports decide the initial segments of `x` indexed by a stationary
set, then `x` belongs to the smaller model. -/
theorem mem_of_supports (hX : IsGenExt N N' P R H) (hs : HasSupports N P R σ) (hY : Y ∈ N)
    (hT : IsTable P R H (aleph1In N) x Y) (hx : x ⊆ aleph1In N)
    (hS : IsStationaryIn N (ZFSet.sep (fun γ ↦ ∃ p ∈ P, DecidesBelow P R Y p γ ∧
      ∀ η ∈ γ, ZFSet.pair p η ∉ σ) (aleph1In N))) : x ∈ N := by
  have hP := hX.P_mem
  have hR := hX.R_mem
  have hset := definable_decidesBelow hP hR hY
  obtain ⟨T, f, hf, hd⟩ := hs.exists_spread hP hset hS
  have hTN := hf.mem
  have hfN := hf.fun_mem
  refine hX.mem_of_linked hY hT hx (Z := ZFSet.sep (fun p ↦ ∃ γ ∈ T, ZFSet.pair γ p ∈ f) P)
    (sep_mem_of_definable (by tvdef) hP) ZFSet.sep_subset (fun p hp q hq ↦ ?_) fun η hη ↦ ?_
  · obtain ⟨-, γ, hγ, h1⟩ := ZFSet.mem_sep.mp hp
    obtain ⟨-, δ, hδ, h2⟩ := ZFSet.mem_sep.mp hq
    rw [(hf.pair_iff γ hγ p).mp h1, (hf.pair_iff δ hδ q).mp h2]
    exact hs.compat hX hf hγ hδ
  · obtain ⟨γ, hγ, h1, h2⟩ := hs.exists_late hX hf hη
    exact ⟨γ, hf.stat.1 hγ, h1, _, h2, ZFSet.mem_sep.mpr ⟨hf.apply_mem γ hγ, γ, hγ,
      (hf.pair_iff γ hγ _).mpr rfl⟩, hd γ hγ⟩

/-- If conditions with late supports force the members of a stationary set of the smaller model
into `S`, then the covering property holds for `S` in the extension. -/
theorem exists_works_of_supports (hX : IsGenExt N N' P R H) (hs : HasSupports N P R σ)
    (hc : StationaryCoveringIn N e h) (hi : IsIndexing (aleph1In N) e) (he : e ∈ N) (hh : h ∈ N)
    (hY : Y ∈ N) (hT : IsTable P R H (aleph1In N) S Y)
    (hS : IsStationaryIn N (ZFSet.sep (fun γ ↦ ∃ p ∈ P, ZFSet.pair p γ ∈ Y ∧
      ∀ η ∈ γ, ZFSet.pair p η ∉ σ) (aleph1In N))) :
    ∃ F ∈ finSubsetsIn N (aleph1In N), Works N' e h S F := by
  have hO := aleph1In_mem (M := N)
  have hFin := finSubsetsIn_mem hO
  have hP := hX.P_mem
  have hR := hX.R_mem
  obtain ⟨T, f, hf, hd⟩ := hs.exists_spread (Φ := fun p γ ↦ ZFSet.pair p γ ∈ Y) hP (by tvdef) hS
  obtain ⟨F, hF, hw⟩ := hc.exists_tail hi he hh hf.mem hf.stat
  have hFN := mem_of_mem_finSubsetsIn hO hF
  have hcv := definable_covIn he hh
  obtain ⟨p, hp⟩ := hX.nonempty
  refine ⟨F, hF, hX.works_of_dense hi (Φ := fun q β ↦ ∃ A ∈ finSubsetsIn N (aleph1In N),
    (∀ γ ∈ A, ZFSet.pair q γ ∈ Y) ∧ CovIn N (aleph1In N) e h F A β) (by tvdef [hcv]) hp
    (fun β hβ q hq _ ↦ ?_) fun β hβ r hr ⟨A, hA, h1, h2⟩ ↦ ⟨A, hA, fun γ hγ ↦
      (hT.mem_iff γ (subset_of_mem_finSubsetsIn hO hA hγ)).mpr ⟨r, hr, h1 γ hγ⟩,
      (covIn_iff hi hO (subset_of_mem_finSubsetsIn hO hA) hβ).mp h2⟩⟩
  obtain ⟨α, hα, hb⟩ := hs.exists_bound hq
  obtain ⟨A, hA, hAT, h1⟩ := hw α hα β hβ
  have hAm {γ : ZFSet.{u}} (hγ : γ ∈ A) := ZFSet.mem_sep.mp (hAT hγ)
  obtain ⟨r, hr, h2, h3⟩ := hs.exists_amalg hX hf hq (finite_of_mem_finSubsetsIn hO hA) fun γ hγ ↦
    ⟨(hAm hγ).1, fun η hη ↦ mem_aleph1In_trans (hf.stat.1 (hAm hγ).1) (hb η hη) (hAm hγ).2⟩
  exact ⟨r, hr, h2, A, hA, fun γ hγ ↦ hT.mono _ (hf.apply_mem γ (hAm hγ).1) r hr γ (h3 γ hγ)
    (hd γ (hAm hγ).1), h1⟩

end IsGenExt

end TopologyByExample.IndependentSplitting
