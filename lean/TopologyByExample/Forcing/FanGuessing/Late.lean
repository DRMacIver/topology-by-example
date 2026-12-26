/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FanGuessing.Labels
public import TopologyByExample.Forcing.FanGuessing.LateStages
import TopologyByExample.Forcing.DiamondModels.Moving
import TopologyByExample.Forcing.DiamondModels.Category
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.QSetIteration.Truth
import TopologyByExample.Forcing.Unpredictable.Limit
import TopologyByExample.Forcing.AxiomConsistency
import TopologyByExample.Forcing.Proper.CountableWitnesses

/-!
# Ordinals which are read from late coordinates

Let `N` be the last model of an iteration of length `ω₂` over a model of CH. Let `K` be a relation
which has a first-order definition in `N`. It relates a countable ordinal `δ`, a function
`t : δ → ω₁`, a set `q` which a fixed relation of `N` assigns to `t`, two subsets of `δ` and a
countable ordinal `ζ`. Suppose that such a `ζ` always exists. Then `N` contains a function
`T : ω₁ → ω₁` such that for each pair `f`, `x` of subsets of `ω₁` the value `T(δ)` is as required
for `T ↾ δ`, `f ∩ δ` and `x ∩ δ`, for stationarily many `δ`.

The value `T(δ)` is read from the generic filter at the coordinate `e(δ)`. The function `e` grows
so fast that the set assigned to `T ↾ δ` is decided by the filter before `e(δ)`. Therefore we can
change `T(δ)` by moving the filter at this coordinate, and the other sets do not change.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Capturing

open TransitiveModel StageReflect ProperIteration MillerReflect DiamondModels
open PPointLimit LaverHitting.Successor Unpredictable Runs PartitionForcing

/-- The function `t` lists the ordinals which are read below `δ`. -/
@[expose] def HistoryAt (w o Λ I g δ t : ZFSet.{u}) : Prop :=
  (∀ u ∈ t, ∃ d ∈ δ, ∃ ζ ∈ o, u = ZFSet.pair d ζ ∧ DecodesBy w o Λ I (Tr g d) ζ) ∧
    ∀ d ∈ δ, ∀ ζ ∈ o, DecodesBy w o Λ I (Tr g d) ζ → ZFSet.pair d ζ ∈ t

/-- The set `a` is the part of `f` in `δ`. -/
@[expose] def CutAt (f δ a : ZFSet.{u}) : Prop := a ⊆ δ ∧ ∀ ξ ∈ δ, ξ ∈ a ↔ ξ ∈ f

/-- The set `q` consists of the members `y` of `Y` for which `t ∪ {(o, y)}` belongs to `F`. -/
private def SectionAt (o Y F t q : ZFSet.{u}) : Prop :=
  q ⊆ Y ∧ ∀ y ∈ Y, y ∈ q ↔ ∃ x ∈ F, (∀ u ∈ x, u ∈ t ∨ u = ZFSet.pair o y) ∧ t ⊆ x ∧
    ZFSet.pair o y ∈ x

private theorem sectionAt_iff {o Y F t q : ZFSet.{u}} : SectionAt o Y F t q ↔
    q ⊆ Y ∧ ∀ y ∈ Y, y ∈ q ↔ insert (ZFSet.pair o y) t ∈ F := by
  refine and_congr_right fun _ ↦ forall_congr' fun y ↦ forall_congr' fun _ ↦ iff_congr .rfl ?_
  constructor
  · rintro ⟨x, hx, h1, h2, h3⟩
    convert hx
    ext u
    rw [ZFSet.mem_insert_iff]
    exact ⟨fun h ↦ h.elim (fun h ↦ h ▸ h3) (h2 ·), fun h ↦ (h1 u h).symm⟩
  · exact fun h ↦ ⟨_, h, fun u hu ↦ (ZFSet.mem_insert_iff.mp hu).symm,
      fun _ h ↦ ZFSet.mem_insert_of_mem _ h, ZFSet.mem_insert _ _⟩

section Definability

open PureDelta0

private theorem nonempty_def (a : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ρ a ≠ ∅) :=
  (isEmpty a).not

private theorem decodes_def (w o Λ I g d ζ : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    DecodesBy (ρ w) (ρ o) (ρ Λ) (ρ I) (Tr (ρ g) (ρ d)) (ρ ζ)) := by
  have h₁ := ball.{u} (w + 1) ((nonempty_def 0).imp (ball (w + 2)
    ((delta0_tr (Λ + 3) 2 1 0).imp (delta0_tr (g + 3) (d + 3) 1 0).not)))
  have h₂ := ball.{u} 0 (bex (w + 2) ((nonempty_def 0).and (bex (w + 3)
    ((delta0_tr (Λ + 4) 2 1 0).and (delta0_tr (g + 4) (d + 4) 1 0)))))
  have h₃ := bex.{u} (w + 1) ((bex_ran (g + 2) ((pair_mem (d + 3) 0 (g + 3)).and
    (bex 0 (bex 0 ((isEmpty 0).and (isPair 0 3 2)))))).and (delta0_tr (I + 2) 1 0 (ζ + 2)))
  refine (bex o (h₁.and (h₂.and h₃))).of_iff fun ρ ↦ ?_
  refine exists_congr fun η ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
    and_congr_right fun _ ↦ exists_congr fun m ↦ and_congr_right fun _ ↦ and_congr_left fun _ ↦ ?_
  constructor
  · rintro ⟨c, -, h, t, -, z, -, hz, hc⟩
    obtain rfl : z = ∅ := hz
    obtain rfl : c = ZFSet.pair ∅ m := hc
    exact h
  · intro h
    exact ⟨_, mem_ran.mpr ⟨_, h⟩, h, {∅}, ZFSet.mem_pair.mpr (.inl rfl), ∅,
      ZFSet.mem_singleton.mpr rfl, rfl, rfl⟩

private theorem historyAt_def (w o Λ I g δ t : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    HistoryAt (ρ w) (ρ o) (ρ Λ) (ρ I) (ρ g) (ρ δ) (ρ t)) :=
  (ball t (bex (δ + 1) (bex (o + 2) ((isPair 1 0 2).and
    (decodes_def (w + 3) (o + 3) (Λ + 3) (I + 3) (g + 3) 1 0))))).and
  (ball δ (ball (o + 1) ((decodes_def (w + 2) (o + 2) (Λ + 2) (I + 2) (g + 2) 1 0).imp
    (pair_mem 1 0 (t + 2)))))

private theorem cutAt_def (f δ a : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ CutAt (ρ f) (ρ δ) (ρ a)) :=
  (subset a δ).and (ball δ ((mem 0 (a + 1)).iff (mem 0 (f + 1))))

private theorem sectionAt_def (o Y F t q : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    SectionAt (ρ o) (ρ Y) (ρ F) (ρ t) (ρ q)) :=
  (subset q Y).and (ball Y ((mem 0 (q + 1)).iff (bex (F + 1)
    ((ball 0 ((mem 0 (t + 3)).or (isPair (o + 3) 2 0))).and
      ((subset (t + 2) 0).and (pair_mem (o + 2) 1 0))))))

end Definability

/-! ### The predicted relation -/

/-- A relation between `δ`, `t`, `q`, `a`, `b` and `ζ` which depends on a model and on
parameters. -/
abbrev Relation := Set ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} →
  ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop

/-- A first-order formula defines the relation in all transitive models. -/
@[expose] def IsFirstOrder (K : Relation.{u}) : Prop := ∀ δ t q a b ζ p : ℕ,
  PureFormula (fun T ρ ↦ K T (ρ δ) (ρ t) (ρ q) (ρ a) (ρ b) (ρ ζ) (fun i ↦ ρ (i + p)))

/-- The set which the relation `F` assigns to `t`. -/
@[expose] def section_ (F Y t : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun y ↦ ZFSet.pair t y ∈ F) Y

/-- The sets `f`, `x` and `E` refute the conclusion. -/
private def Fails (K : Relation.{u}) (ps : ℕ → ZFSet.{u}) (T : Set ZFSet.{u})
    (w o Y Λ I F₁ F₂ g f x E : ZFSet.{u}) : Prop :=
  (∀ u ∈ F₁, u ∉ F₂) ∧ PureDelta0.ClubAt o E ∧ ∀ δ ∈ E, ∃ t ∈ T, ∃ q ∈ T, ∃ a ∈ T, ∃ b ∈ T,
    ∃ ζ ∈ o, (HistoryAt w o Λ I g δ t ∧ SectionAt o Y F₁ t q ∧ CutAt f δ a ∧ CutAt x δ b ∧
      DecodesBy w o Λ I (Tr g δ) ζ) ∧ ¬ K T δ t q a b ζ ps

private theorem fails_def {K : Relation.{u}} (hK : IsFirstOrder K)
    (w o Y Λ I F₁ F₂ g f x E p : ℕ) : PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
      Fails K (fun i ↦ ρ (i + p)) T (ρ w) (ρ o) (ρ Y) (ρ Λ) (ρ I) (ρ F₁) (ρ F₂) (ρ g) (ρ f) (ρ x)
        (ρ E)) := by
  have h := (historyAt_def.{u} (w + 6) (o + 6) (Λ + 6) (I + 6) (g + 6) 5 4).and
    ((sectionAt_def (o + 6) (Y + 6) (F₁ + 6) 4 3).and ((cutAt_def (f + 6) 5 2).and
      ((cutAt_def (x + 6) 5 1).and
        (decodes_def (w + 6) (o + 6) (Λ + 6) (I + 6) (g + 6) 5 0))))
  exact ((PureDelta0.ball F₁ (PureDelta0.mem 0 (F₂ + 1)).not).toPureFormula).and
    ((PureDelta0.clubAt o E).toPureFormula.and (.ball E (.ex (.ex (.ex (.ex (.bex (o + 5)
      (h.toPureFormula.and (hK 5 4 3 2 1 0 (p + 6)).not))))))))

section Sets

variable {w o Λ I g g' δ t F Y : ZFSet.{u}} {V : Set ZFSet.{u}} [TransitiveModel V]

private theorem decodes_congr {X X' : ZFSet.{u} → ZFSet.{u} → Prop} {ζ : ZFSet.{u}}
    (h : ∀ n ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, X n k ↔ X' n k)
    (hd : DecodesBy ZFSet.omega o Λ I X ζ) : DecodesBy ZFSet.omega o Λ I X' ζ := by
  obtain ⟨η, hη, h1, h2, m, hm, h3, h4⟩ := hd
  refine ⟨η, hη, fun n hn h0 k hk ht hx ↦ h1 n hn h0 k hk ht ((h n hn k hk).mpr hx),
    fun a ha ↦ ?_, m, hm, (h _ ZFSet.omega_zero m hm).mp h3, h4⟩
  obtain ⟨n, hn, h0, k, hk, ht, hx⟩ := h2 a ha
  exact ⟨n, hn, h0, k, hk, ht, (h n hn k hk).mp hx⟩

/-- The function which lists the ordinals read below `δ`. -/
private noncomputable def hist (o Λ I g δ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun d ζ ↦ DecodesBy ZFSet.omega o Λ I (Tr g d) ζ) δ o

private theorem pair_mem_hist {d ζ : ZFSet.{u}} : ZFSet.pair d ζ ∈ hist o Λ I g δ ↔
    d ∈ δ ∧ ζ ∈ o ∧ DecodesBy ZFSet.omega o Λ I (Tr g d) ζ := by
  rw [hist, ZFSet.mem_pairSep]
  constructor
  · rintro ⟨_, hd, _, hζ, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hd, hζ, h⟩
  · exact fun ⟨hd, hζ, h⟩ ↦ ⟨d, hd, ζ, hζ, rfl, h⟩

private theorem hist_subset : hist o Λ I g δ ⊆ ZFSet.prod δ o := fun z hz ↦ by
  obtain ⟨d, hd, ζ, hζ, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
  exact ZFSet.pair_mem_prod.mpr ⟨hd, hζ⟩

private theorem historyAt_iff : HistoryAt ZFSet.omega o Λ I g δ t ↔ t = hist o Λ I g δ := by
  constructor
  · rintro ⟨h1, h2⟩
    ext u
    constructor
    · intro hu
      obtain ⟨d, hd, ζ, hζ, rfl, h⟩ := h1 u hu
      exact pair_mem_hist.mpr ⟨hd, hζ, h⟩
    · intro hu
      obtain ⟨d, -, ζ, -, rfl⟩ := ZFSet.mem_prod.mp (hist_subset hu)
      obtain ⟨hd, hζ, h⟩ := pair_mem_hist.mp hu
      exact h2 d hd ζ hζ h
  · rintro rfl
    refine ⟨fun u hu ↦ ?_, fun d hd ζ hζ h ↦ pair_mem_hist.mpr ⟨hd, hζ, h⟩⟩
    obtain ⟨d, -, ζ, -, rfl⟩ := ZFSet.mem_prod.mp (hist_subset hu)
    obtain ⟨hd, hζ, h⟩ := pair_mem_hist.mp hu
    exact ⟨d, hd, ζ, hζ, rfl, h⟩

private theorem hist_congr (h : ∀ d ∈ δ, ∀ n ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega,
    Tr g d n k ↔ Tr g' d n k) : hist o Λ I g δ = hist o Λ I g' δ := by
  refine historyAt_iff.mp ⟨fun u hu ↦ ?_, fun d hd ζ hζ h' ↦ pair_mem_hist.mpr
    ⟨hd, hζ, decodes_congr (fun n hn k hk ↦ (h d hd n hn k hk).symm) h'⟩⟩
  obtain ⟨d, -, ζ, -, rfl⟩ := ZFSet.mem_prod.mp (hist_subset hu)
  obtain ⟨hd, hζ, h'⟩ := pair_mem_hist.mp hu
  exact ⟨d, hd, ζ, hζ, rfl, decodes_congr (h d hd) h'⟩

private theorem hist_mem (ho : o ∈ V) (hΛ : Λ ∈ V) (hI : I ∈ V) (hg : g ∈ V) (hδ : δ ∈ V) :
    hist o Λ I g δ ∈ V := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have h0 := empty_mem V
  exact pairSep_mem (by unfold DecodesBy Tr; zfdef) hδ ho

private theorem restrict_hist (hδ : δ ⊆ o) :
    restrict (hist o Λ I g o) δ = hist o Λ I g δ := by
  refine historyAt_iff.mp ⟨fun u hu ↦ ?_, fun d hd ζ hζ h ↦ mem_restrict.mpr
    ⟨pair_mem_hist.mpr ⟨hδ hd, hζ, h⟩, d, hd, ζ, rfl⟩⟩
  obtain ⟨hu, d, hd, ζ, rfl⟩ := mem_restrict.mp hu
  obtain ⟨-, hζ, h⟩ := pair_mem_hist.mp hu
  exact ⟨d, hd, ζ, hζ, rfl, h⟩

private theorem cutAt_iff {f a : ZFSet.{u}} : CutAt f δ a ↔ a = f ∩ δ := by
  constructor
  · rintro ⟨h1, h2⟩
    ext ξ
    rw [ZFSet.mem_inter]
    exact ⟨fun h ↦ ⟨(h2 ξ (h1 h)).mp h, h1 h⟩, fun h ↦ (h2 ξ h.2).mpr h.1⟩
  · rintro rfl
    exact ⟨fun _ h ↦ (ZFSet.mem_inter.mp h).2, fun ξ hξ ↦ by simp [hξ]⟩

private theorem eq_insert_iff {p x : ZFSet.{u}} : x = insert p t ↔
    (∀ u ∈ x, u = p ∨ u ∈ t) ∧ t ⊆ x ∧ p ∈ x := by
  constructor
  · rintro rfl
    exact ⟨fun u hu ↦ ZFSet.mem_insert_iff.mp hu, fun _ h ↦ ZFSet.mem_insert_of_mem _ h,
      ZFSet.mem_insert _ _⟩
  · rintro ⟨h1, h2, h3⟩
    ext u
    rw [ZFSet.mem_insert_iff]
    exact ⟨h1 u, fun h ↦ h.elim (fun h ↦ h ▸ h3) (h2 ·)⟩

private theorem insert_inj {y y' t' : ZFSet.{u}} (ht : t ⊆ ZFSet.prod o o)
    (ht' : t' ⊆ ZFSet.prod o o)
    (h : insert (ZFSet.pair o y) t = insert (ZFSet.pair o y') t') : t = t' ∧ y = y' := by
  have key {s : ZFSet.{u}} (hs : s ⊆ ZFSet.prod o o) (v : ZFSet.{u}) : ZFSet.pair o v ∉ s :=
    fun h ↦ ZFSet.mem_irrefl o (ZFSet.pair_mem_prod.mp (hs h)).1
  have hy : ZFSet.pair o y = ZFSet.pair o y' :=
    (ZFSet.mem_insert_iff.mp (h ▸ ZFSet.mem_insert _ _ : ZFSet.pair o y ∈
      insert (ZFSet.pair o y') t')).resolve_right (key ht' y)
  obtain rfl := (ZFSet.pair_inj.mp hy).2
  refine ⟨?_, rfl⟩
  ext u
  constructor
  · intro hu
    exact (ZFSet.mem_insert_iff.mp (h ▸ ZFSet.mem_insert_of_mem _ hu)).resolve_left
      fun h' ↦ key ht y (by rwa [h'] at hu)
  · intro hu
    exact (ZFSet.mem_insert_iff.mp (h ▸ ZFSet.mem_insert_of_mem _ hu)).resolve_left
      fun h' ↦ key ht' y (by rwa [h'] at hu)

/-- The set which contains the sets `t ∪ {(o, y)}`. -/
private noncomputable def carrierSet (o Y : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.prod o o ∪ ZFSet.prod {o} Y

private theorem insert_subset {y : ZFSet.{u}} (ht : t ⊆ ZFSet.prod o o) (hy : y ∈ Y) :
    insert (ZFSet.pair o y) t ⊆ carrierSet o Y := fun u hu ↦ by
  rcases ZFSet.mem_insert_iff.mp hu with rfl | hu
  · exact ZFSet.mem_union.mpr (.inr (ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, hy⟩))
  · exact ZFSet.mem_union.mpr (.inl (ht hu))

private theorem exists_families (ho : o ∈ V) (hY : Y ∈ V) (hF : F ∈ V) :
    ∃ F₁ ∈ V, ∃ F₂ ∈ V, (∀ u ∈ F₁, u ∉ F₂) ∧ ∀ t ∈ V, t ⊆ ZFSet.prod o o → ∀ y ∈ Y,
      (insert (ZFSet.pair o y) t ∈ F₁ ↔ ZFSet.pair t y ∈ F) ∧
      (insert (ZFSet.pair o y) t ∈ F₂ ↔ ZFSet.pair t y ∉ F) := by
  have hoo := prod_mem ho ho
  have hZ : carrierSet o Y ∈ V := union_mem hoo (prod_mem (singleton_mem ho) hY)
  have hPo := powersetIn_mem hoo
  have hPZ := powersetIn_mem hZ
  let A₁ := ZFSet.sep (fun x ↦ ∃ t ∈ powersetIn V (ZFSet.prod o o), ∃ y ∈ Y,
    x = insert (ZFSet.pair o y) t ∧ ZFSet.pair t y ∈ F) (powersetIn V (carrierSet o Y))
  let A₂ := ZFSet.sep (fun x ↦ ∃ t ∈ powersetIn V (ZFSet.prod o o), ∃ y ∈ Y,
    x = insert (ZFSet.pair o y) t ∧ ZFSet.pair t y ∉ F) (powersetIn V (carrierSet o Y))
  have h₁ : A₁ ∈ V := sep_mem_of_definable (by simp only [eq_insert_iff]; zfdef) hPZ
  have h₂ : A₂ ∈ V := sep_mem_of_definable (by simp only [eq_insert_iff]; zfdef) hPZ
  refine ⟨A₁, h₁, A₂, h₂,
    fun u h h' ↦ ?_, fun t ht hts y hy ↦ ⟨⟨fun h ↦ ?_, fun h ↦ ?_⟩, fun h ↦ ?_, fun h ↦ ?_⟩⟩
  · obtain ⟨-, t, ht, y, -, rfl, h1⟩ := ZFSet.mem_sep.mp h
    obtain ⟨-, t', ht', y', -, he, h2⟩ := ZFSet.mem_sep.mp h'
    obtain ⟨rfl, rfl⟩ := insert_inj ((mem_powersetIn hoo).mp ht).2
      ((mem_powersetIn hoo).mp ht').2 he
    exact h2 h1
  · obtain ⟨-, t', ht', y', -, he, h2⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, rfl⟩ := insert_inj hts ((mem_powersetIn hoo).mp ht').2 he
    exact h2
  · exact ZFSet.mem_sep.mpr ⟨(mem_powersetIn hZ).mpr ⟨insert_mem (pair_mem ho (trans hY hy)) ht,
      insert_subset hts hy⟩, t, (mem_powersetIn hoo).mpr ⟨ht, hts⟩, y, hy, rfl, h⟩
  · obtain ⟨-, t', ht', y', -, he, h2⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, rfl⟩ := insert_inj hts ((mem_powersetIn hoo).mp ht').2 he
    exact h2
  · exact ZFSet.mem_sep.mpr ⟨(mem_powersetIn hZ).mpr ⟨insert_mem (pair_mem ho (trans hY hy)) ht,
      insert_subset hts hy⟩, t, (mem_powersetIn hoo).mpr ⟨ht, hts⟩, y, hy, rfl, h⟩

private theorem countable_func (ht : t ∈ V) (hf : IsFunction t) (hδ : δ ∈ V)
    (hs : t ⊆ ZFSet.prod δ o) (hc : IsCountableIn V δ) : IsCountableIn V t := by
  have hd := isCountableIn_of_subset (dom_mem ht) hδ (fun d hd ↦ by
    obtain ⟨v, hv⟩ := mem_dom.mp hd
    exact (ZFSet.pair_mem_prod.mp (hs hv)).1) hc
  refine isCountableIn_of_subset ht (prod_mem (dom_mem ht) (ran_mem ht)) (fun p hp ↦ ?_)
    (_root_.TopologyByExample.Forcing.isCountableIn_prod (dom_mem ht) (ran_mem ht) hd
      (countable_ran_of_isFunction ht hf hd))
  obtain ⟨x, y, rfl⟩ := hf.1 p hp
  exact ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨_, hp⟩, mem_ran.mpr ⟨_, hp⟩⟩

end Sets

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {B Sh Λ I e : ZFSet.{u}}
  {G : Set ZFSet.{u}}

/-- The colouring `g` lists the values shown by the coordinates `e(δ)`. -/
private def Shows (Sh e : ZFSet.{u}) (G : Set ZFSet.{u}) (g : ZFSet.{u}) : Prop :=
  ∀ δ d, ZFSet.pair δ d ∈ e → ∀ n ∈ ZFSet.omega, ∀ l ∈ ZFSet.omega,
    (Tr g δ n l ↔ DiamondModels.Reads Sh (coord G d) n l)

/-- The part of the history before a coordinate belongs to the stage of this coordinate. -/
private theorem hist_mem_stage (hG : IsGeneric (full S) G) (hS : SubsetsOf S B)
    (hB : B ∈ M.carrier) (hSh : Sh ∈ M.carrier) (hΛ : Λ ∈ M.carrier) (hI : I ∈ M.carrier)
    (he : e ∈ M.carrier) (hei : IsInjection (aleph1In M.carrier) (aleph2In M.carrier) e)
    {g δ ρ : ZFSet.{u}} (hg : Shows Sh e G g) (hδ : δ ∈ aleph1In M.carrier)
    (hρ : ρ ∈ aleph2In M.carrier) (hδρ : ∀ d ∈ δ, ∀ c, ZFSet.pair d c ∈ e → c ∈ ρ) :
    hist (aleph1In M.carrier) Λ I g δ ∈ (stage hG hρ).carrier := by
  have hδs : δ ⊆ aleph1In M.carrier := isOrdinal_aleph1In.isTransitive _ hδ
  have hδM := trans aleph1In_mem hδ
  have hf : ZFSet.IsFunc δ ρ (restrict e δ) := by
    refine ⟨fun z hz ↦ ?_, fun d hd ↦ ?_⟩
    · obtain ⟨hz, d, hd, c, rfl⟩ := mem_restrict.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hd, hδρ d hd c hz⟩
    · obtain ⟨c, hc, hu⟩ := hei.1.2 d (hδs hd)
      exact ⟨c, mem_restrict.mpr ⟨hc, d, hd, c, rfl⟩, fun c' h ↦ hu c' (mem_restrict.mp h).1⟩
  have hρi := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hρ
  obtain ⟨ν, hν, hνn, h⟩ := exists_colouring_name (hb := hρi) hS hB hSh (restrict_mem he hδM) hf
  have hsub := isOrdinal_aleph2In.isTransitive _ hρ
  have hK := upTo_generic hρi hsub hG
  rw [hist_congr (g' := val (upTo S hρi G) ν) fun d hd n hn k hk ↦ by
    obtain ⟨c, hc, -⟩ := hei.1.2 d (hδs hd)
    rw [hg d c hc n hn k hk, h _ hK d c (mem_restrict.mpr ⟨hc, d, hd, c, rfl⟩) n hn k hk,
      coord_upTo hsub hG (hδρ d hd c hc)]]
  have hMV := ground_stage hG hρ
  exact hist_mem (hMV aleph1In_mem) (hMV hΛ) (hMV hI) ⟨ν, hν, hνn, rfl⟩ (hMV hδM)

/-- **An ordinal is read from each coordinate.** -/
private theorem exists_decoded (hG : IsGeneric (full S) G) (hT : IsTable M.carrier Λ I)
    (hloc : ProperPreservation.Localizes M.carrier M.carrier (finalModel hG).carrier)
    {g δ : ZFSet.{u}} (hg : g ∈ (finalModel hG).carrier) (hδ : δ ∈ aleph1In M.carrier)
    (hgf : ∀ n ∈ ZFSet.omega, ∃ l ∈ ZFSet.omega, Tr g δ n l ∧
      ∀ l' ∈ ZFSet.omega, Tr g δ n l' → l' = l) :
    ∃ ζ ∈ aleph1In M.carrier, DecodesBy ZFSet.omega (aleph1In M.carrier) Λ I (Tr g δ) ζ := by
  let x := ZFSet.pairSep (fun n k ↦ Tr g δ n k) ZFSet.omega ZFSet.omega
  have hw : ZFSet.omega.{u} ∈ (finalModel hG).carrier := omega_mem
  have hδV := ground_subset hG (trans aleph1In_mem hδ)
  have hx : x ∈ (finalModel hG).carrier := pairSep_mem (by unfold Tr; zfdef) hw hw
  have hxi {n k : ZFSet.{u}} : ZFSet.pair n k ∈ x ↔ n ∈ ZFSet.omega ∧ k ∈ ZFSet.omega ∧
      Tr g δ n k := by
    rw [ZFSet.mem_pairSep]
    constructor
    · rintro ⟨_, hd, _, hζ, he, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hd, hζ, h⟩
    · exact fun ⟨hd, hζ, h⟩ ↦ ⟨n, hd, k, hζ, rfl, h⟩
  have hxf : ZFSet.IsFunc ZFSet.omega ZFSet.omega x := by
    refine ⟨fun z hz ↦ ?_, fun n hn ↦ ?_⟩
    · obtain ⟨d, hd, ζ, hζ, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hd, hζ⟩
    · obtain ⟨l, hl, h, hu⟩ := hgf n hn
      exact ⟨l, hxi.mpr ⟨hn, hl, h⟩, fun l' h' ↦ hu l' (hxi.mp h').2.1 (hxi.mp h').2.2⟩
  obtain ⟨η, hη, h1, h2⟩ := hT.exists_label (ground_subset hG) hloc hx hxf
  obtain ⟨m, hm, h, -⟩ := hgf ∅ ZFSet.omega_zero
  obtain ⟨ζ, hζ, h3, -⟩ := hT.enum η hη m hm
  exact ⟨ζ, hζ, decodes_congr (fun n hn k hk ↦ ⟨fun h ↦ (hxi.mp h).2.2, fun h ↦ hxi.mpr
    ⟨hn, hk, h⟩⟩) ⟨η, hη, h1, h2, m, hm, hxi.mpr ⟨ZFSet.omega_zero, hm, h⟩, h3⟩⟩

/-- Only one ordinal is read from each coordinate. -/
private theorem decoded_unique (hT : IsTable M.carrier Λ I) {g δ ζ ζ' : ZFSet.{u}}
    (hgf : ∀ n ∈ ZFSet.omega, ∃ l ∈ ZFSet.omega, Tr g δ n l ∧
      ∀ l' ∈ ZFSet.omega, Tr g δ n l' → l' = l)
    (h : DecodesBy ZFSet.omega (aleph1In M.carrier) Λ I (Tr g δ) ζ)
    (h' : DecodesBy ZFSet.omega (aleph1In M.carrier) Λ I (Tr g δ) ζ') : ζ = ζ' := by
  obtain ⟨l, -, -, hu⟩ := hgf ∅ ZFSet.omega_zero
  have hc : ∀ n ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, Tr g δ n k ↔ k ∈ ZFSet.omega ∧ Tr g δ n k :=
    fun n _ k hk ↦ ⟨fun h ↦ ⟨hk, h⟩, And.right⟩
  exact hT.unique (X := fun n k ↦ k ∈ ZFSet.omega ∧ Tr g δ n k)
    (fun m m' h h' ↦ (hu m h.1 h.2).trans (hu m' h'.1 h'.2).symm)
    (decodes_congr hc h) (decodes_congr hc h')

private theorem hist_isFunc {g δ : ZFSet.{u}} (hδ : δ ⊆ aleph1In M.carrier)
    (h : ∀ d ∈ aleph1In M.carrier, ∃ ζ ∈ aleph1In M.carrier,
      DecodesBy ZFSet.omega (aleph1In M.carrier) Λ I (Tr g d) ζ ∧ ∀ ζ',
        DecodesBy ZFSet.omega (aleph1In M.carrier) Λ I (Tr g d) ζ' → ζ' = ζ) :
    ZFSet.IsFunc δ (aleph1In M.carrier) (hist (aleph1In M.carrier) Λ I g δ) := by
  refine ⟨hist_subset, fun d hd ↦ ?_⟩
  obtain ⟨ζ, hζ, h1, h2⟩ := h d (hδ hd)
  exact ⟨ζ, pair_mem_hist.mpr ⟨hd, hζ, h1⟩, fun ζ' h' ↦ h2 ζ' (pair_mem_hist.mp h').2.2⟩

private theorem section_eq {o Y F F₁ t : ZFSet.{u}}
    (h : ∀ y ∈ Y, insert (ZFSet.pair o y) t ∈ F₁ ↔ ZFSet.pair t y ∈ F) :
    SectionAt o Y F₁ t (section_ F Y t) :=
  sectionAt_iff.mpr ⟨ZFSet.sep_subset, fun y hy ↦ by
    rw [h y hy, section_, ZFSet.mem_sep]
    exact and_iff_right hy⟩

/-- **A function which predicts a first-order relation.** -/
theorem exists_predicting (hG : IsGeneric (full S) G) (hAll : AllPic S) (hCH : CHIn M.carrier)
    (hI : Invariant S ∅) (hS : SubsetsOf S B) (hB : B ∈ M.carrier)
    (hBc : IsCountableIn M.carrier B) (hSh : Sh ∈ M.carrier)
    (hread : ∀ A, IsGeneric (full S) A → ∀ γ ∈ aleph2In M.carrier, ∀ n ∈ ZFSet.omega,
      ∃ l ∈ ZFSet.omega, DiamondModels.Reads Sh (coord A γ) n l ∧
        ∀ l' ∈ ZFSet.omega, DiamondModels.Reads Sh (coord A γ) n l' → l' = l)
    (hT : IsTable M.carrier Λ I)
    (hloc : ProperPreservation.Localizes M.carrier M.carrier (finalModel hG).carrier)
    (hcan : CanRead S B Sh Λ I G) {Y F : ZFSet.{u}} (hY : Y ∈ M.carrier)
    (hYi : HasInjectionIn M.carrier Y (aleph1In M.carrier)) (hF : F ∈ (finalModel hG).carrier)
    {K : Relation.{u}} (hK : IsFirstOrder K) {ps : List ZFSet.{u}} (hps : ∀ p ∈ ps, p ∈ M.carrier)
    (hex : ∀ δ ∈ aleph1In M.carrier, δ ≠ ∅ → ∀ t ∈ (finalModel hG).carrier,
      ZFSet.IsFunc δ (aleph1In M.carrier) t → ∀ a ∈ (finalModel hG).carrier, a ⊆ δ →
        ∀ b ∈ (finalModel hG).carrier, b ⊆ δ → ∃ ζ ∈ aleph1In M.carrier,
          K (finalModel hG).carrier δ t (section_ F Y t) a b ζ (envOfList ps)) :
    ∃ T ∈ (finalModel hG).carrier,
      ZFSet.IsFunc (aleph1In M.carrier) (aleph1In M.carrier) T ∧
      ∀ f ∈ (finalModel hG).carrier, ∀ x ∈ (finalModel hG).carrier,
        ∀ E ∈ (finalModel hG).carrier, PureDelta0.ClubAt (aleph1In M.carrier) E →
          ∃ δ ∈ E, δ ≠ ∅ ∧ ∃ ζ, ZFSet.pair δ ζ ∈ T ∧ K (finalModel hG).carrier δ (restrict T δ)
            (section_ F Y (restrict T δ)) (f ∩ δ) (x ∩ δ) ζ (envOfList ps) := by
  let W := finalModel hG
  let o := aleph1In M.carrier
  have hκ := ZFSet.mem_insert (aleph2In M.carrier) (aleph2In M.carrier)
  have hMW : M.carrier ⊆ W.carrier := ground_subset hG
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have ho : o ∈ M.carrier := aleph1In_mem
  have hΛ := hT.list_mem
  have hIM := hT.enum_mem
  have hoT {δ : ZFSet.{u}} (h : δ ∈ o) : δ ⊆ o := isOrdinal_aleph1In.isTransitive _ h
  have hoc : IsCardinalIn M.carrier o := isCardinalIn_aleph1In
  have hwo : ZFSet.omega.{u} ⊆ o := omega_subset_aleph1In
  -- The families of the sets `t ∪ {(o, y)}`.
  obtain ⟨F₁, ⟨σ₁, hσ₁, hσ₁n, rfl⟩, F₂, ⟨σ₂, hσ₂, hσ₂n, rfl⟩, hdisj, hfam⟩ :=
    exists_families (hMW ho) (hMW hY) hF
  have hso : ({o} : ZFSet.{u}) ∈ M.carrier := singleton_mem ho
  have hZ : carrierSet o Y ∈ M.carrier := union_mem (prod_mem ho ho) (prod_mem hso hY)
  have hoi : HasInjectionIn M.carrier o o := hasInjectionIn_refl ho
  have hsoi : HasInjectionIn M.carrier {o} o := hasInjectionIn_trans hso hw ho
    (isCountableIn_singleton ho) (hasInjectionIn_of_subset hw hwo)
  have hZi : HasInjectionIn M.carrier (carrierSet o Y) o := hasInjectionIn_union_of_card ho hoc hwo
    (prod_mem ho ho) (prod_mem hso hY) (hasInjectionIn_prod_of_bounds ho hoc hwo ho ho hoi hoi)
    (hasInjectionIn_prod_of_bounds ho hoc hwo hso hY hsoi hYi)
  obtain ⟨e, he, hei, hfast⟩ := exists_fast_kept hG hAll hCH hZ hZi hσ₁ hσ₁n hσ₂ hσ₂n
  obtain ⟨ν, hν, hνn, hshow⟩ := exists_colouring_name (hb := hκ) hS hB hSh he hei.1
  have hgf {A : Set ZFSet.{u}} (hA : IsGeneric (full S) A) {δ : ZFSet.{u}} (hδ : δ ∈ o) :
      ∀ n ∈ ZFSet.omega, ∃ l ∈ ZFSet.omega, Tr (val A ν) δ n l ∧
        ∀ l' ∈ ZFSet.omega, Tr (val A ν) δ n l' → l' = l := fun n hn ↦ by
    obtain ⟨c, hc, -⟩ := hei.1.2 δ hδ
    obtain ⟨l, hl, h1, h2⟩ := hread A hA c (ZFSet.pair_mem_prod.mp (hei.1.1 hc)).2 n hn
    exact ⟨l, hl, (hshow A hA δ c hc n hn l hl).mpr h1, fun l' hl' h ↦
      h2 l' hl' ((hshow A hA δ c hc n hn l' hl').mp h)⟩
  have hg : val G ν ∈ W.carrier := ⟨ν, hν, hνn, rfl⟩
  have hdec : ∀ d ∈ o, ∃ ζ ∈ o, DecodesBy ZFSet.omega o Λ I (Tr (val G ν) d) ζ ∧ ∀ ζ',
      DecodesBy ZFSet.omega o Λ I (Tr (val G ν) d) ζ' → ζ' = ζ := fun d hd ↦ by
    obtain ⟨ζ, hζ, h⟩ := exists_decoded hG hT hloc hg hd (hgf hG hd)
    exact ⟨ζ, hζ, h, fun ζ' h' ↦ decoded_unique hT (hgf hG hd) h' h⟩
  have hhm {δ : ZFSet.{u}} (hδ : δ ∈ W.carrier) : hist o Λ I (val G ν) δ ∈ W.carrier :=
    hist_mem (hMW ho) (hMW hΛ) (hMW hIM) hg hδ
  refine ⟨hist o Λ I (val G ν) o, hhm (hMW ho), hist_isFunc (fun _ h ↦ h) hdec, ?_⟩
  rintro _ ⟨σf, hσf, hσfn, rfl⟩ _ ⟨σx, hσx, hσxn, rfl⟩ E₀ hE₀ hE₀c
  by_contra! hcon
  -- We omit zero from the closed unbounded set.
  obtain ⟨σE, hσE, hσEn, hEv⟩ : ZFSet.sep (fun δ ↦ δ ≠ ∅) E₀ ∈ W.carrier := by
    have h0 := empty_mem W.carrier
    exact sep_mem_of_definable (by zfdef) hE₀
  have hEi {δ : ZFSet.{u}} : δ ∈ val G σE ↔ δ ∈ E₀ ∧ δ ≠ ∅ := by
    rw [hEv]; exact ZFSet.mem_sep
  have hE : PureDelta0.ClubAt o (val G σE) := by
    refine ⟨fun _ h ↦ hE₀c.1 (hEi.mp h).1, fun α hα ↦ ?_, fun α hα h0 h ↦ hEi.mpr
      ⟨hE₀c.2.2 α hα h0 fun β hβ ↦ ?_, h0⟩⟩
    · obtain ⟨β, hβ, hαβ⟩ := hE₀c.2.1 α hα
      exact ⟨β, hEi.mpr ⟨hβ, fun h ↦ ZFSet.notMem_empty α (h ▸ hαβ)⟩, hαβ⟩
    · obtain ⟨ξ, hξ, h⟩ := h β hβ
      exact ⟨ξ, (hEi.mp hξ).1, h⟩
  -- A condition which forces that the sets refute the conclusion.
  have hfail : Fails K (envOfList ps) W.carrier ZFSet.omega o Y Λ I (val G σ₁) (val G σ₂)
      (val G ν) (val G σf) (val G σx) (val G σE) := by
    refine ⟨hdisj, hE, fun δ hδ ↦ ?_⟩
    have hδo := hE.1 hδ
    have hδW := hMW (trans ho hδo)
    obtain ⟨ζ, hζ, h, -⟩ := hdec δ hδo
    have hts : hist o Λ I (val G ν) δ ⊆ ZFSet.prod o o := fun z hz ↦ by
      obtain ⟨d, hd, ζ, hζ, rfl⟩ := ZFSet.mem_prod.mp (hist_subset hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hoT hδo hd, hζ⟩
    have hq : section_ F Y (hist o Λ I (val G ν) δ) ∈ W.carrier := by
      have h1 := hhm hδW
      exact sep_mem_of_definable (by zfdef) (hMW hY)
    refine ⟨_, hhm hδW, _, hq, val G σf ∩ δ, inter_mem ⟨σf, hσf, hσfn, rfl⟩ hδW, val G σx ∩ δ,
      inter_mem ⟨σx, hσx, hσxn, rfl⟩ hδW, ζ, hζ, ⟨historyAt_iff.mpr rfl, section_eq fun y hy ↦
        (hfam _ (hhm hδW) hts y hy).1, cutAt_iff.mpr rfl, cutAt_iff.mpr rfl, h⟩, ?_⟩
    have := hcon δ (hEi.mp hδ).1 (hEi.mp hδ).2 ζ (pair_mem_hist.mpr ⟨hδo, hζ, h⟩)
    rwa [restrict_hist (hoT hδo)] at this
  obtain ⟨R, -, hRf, hRt⟩ := exists_forcing_relation M (P S hκ)
    (names := [σ₁, σ₂, ν, σf, σx, σE]) (consts := [ZFSet.omega, o, Y, Λ, I] ++ ps)
    (fails_def hK 8 9 10 11 12 2 3 4 5 6 7 13) (Z := insert ∅ ∅)
    (insert_mem (empty_mem _) (empty_mem _))
    (by simpa using ⟨⟨hσ₁, hσ₁n⟩, ⟨hσ₂, hσ₂n⟩, ⟨hν, hνn⟩, ⟨hσf, hσfn⟩, ⟨hσx, hσxn⟩, ⟨hσE, hσEn⟩⟩)
    (by
      intro c hc
      rcases List.mem_append.mp hc with hc | hc
      · simp only [List.mem_cons, List.not_mem_nil, or_false] at hc
        rcases hc with rfl | rfl | rfl | rfl | rfl
        exacts [hw, ho, hY, hΛ, hIM]
      · exact hps c hc)
  obtain ⟨p₀, hp₀, hpR⟩ := (hRt G hG ∅ (ZFSet.mem_insert _ _)).mp hfail
  -- The moved filter.
  obtain ⟨δ, hδ, hδ0, hδE, γ, hγ, hδγ, hmove⟩ := exists_moved hI isLimitOrdinal_aleph2In.2.2
    (hAll.isProper_stage hκ) hS hB hBc he hei hG hp₀ hσf hσfn hσx hσxn hσE hσEn hE
  obtain ⟨ρ, hργ, hδρ, hkept⟩ := hfast δ γ hδγ
  have hγT := isOrdinal_aleph2In.isTransitive _ hγ
  have hρ := hγT hργ
  have hδW := hMW (trans ho hδ)
  let t := hist o Λ I (val G ν) δ
  have htW : t ∈ W.carrier := hhm hδW
  have htf : ZFSet.IsFunc δ o t := hist_isFunc (hoT hδ) hdec
  have hts : t ⊆ ZFSet.prod o o := fun z hz ↦ by
    obtain ⟨d, hd, ζ, hζ, rfl⟩ := ZFSet.mem_prod.mp (hist_subset hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hoT hδ hd, hζ⟩
  have htρ : t ∈ (stage hG hρ).carrier :=
    hist_mem_stage hG hS hB hSh hΛ hIM he hei (hshow G hG) hδ hρ hδρ
  have hδc : IsCountableIn W.carrier δ := by
    obtain ⟨i, hi, hii⟩ := isCountableIn_of_mem_aleph1In hδ
    exact ⟨i, hMW hi, hii⟩
  have htc : IsCountableIn W.carrier t :=
    countable_func htW (isFunction_of_isFunc htf) hδW hist_subset hδc
  obtain ⟨ζ, hζ, hKζ⟩ := hex δ hδ hδ0 t htW htf (val G σf ∩ δ)
    (inter_mem ⟨σf, hσf, hσfn, rfl⟩ hδW) (fun _ h ↦ (ZFSet.mem_inter.mp h).2) (val G σx ∩ δ)
    (inter_mem ⟨σx, hσx, hσxn, rfl⟩ hδW) fun _ h ↦ (ZFSet.mem_inter.mp h).2
  obtain ⟨Ψ, hΨ, hinv, hsym, x, hxf, hxd, hxr⟩ := hcan γ hγ ζ hζ
  obtain ⟨G', hp₀', hG'⟩ := hmove Ψ hΨ hinv hsym
  have hcar : (M.extend _ hG'.generic).carrier = W.carrier := hG'.carrier.symm
  obtain ⟨hdisj', hE', hc⟩ := ((hRf p₀ ∅).mp hpR).2.2 G' hG'.generic hp₀'
  have hsame {τ s : ZFSet.{u}} (hτ : τ ∈ [σf, σx, σE]) (hs : s ∈ δ) :
      s ∈ val G τ ↔ s ∈ val G' τ := hG'.same τ hτ s hs
  obtain ⟨t', -, q', -, a', -, b', -, ζ', hζ', ⟨h1, h2, h3, h4, h5⟩, h6⟩ := hc δ
    (hE'.2.2 δ hδ hδ0 fun β hβ ↦ by
      obtain ⟨ξ, h1, h2, h3⟩ := hδE β hβ
      exact ⟨ξ, (hsame (by simp) h3).mp h1, h2, h3⟩)
  -- The history does not change.
  obtain rfl : t = t' := by
    refine Eq.trans (hist_congr fun d hd n hn k hk ↦ ?_) (historyAt_iff.mp h1).symm
    obtain ⟨c, hc, -⟩ := hei.1.2 d (hoT hδ hd)
    have hcγ := (isOrdinal_aleph2In.mem hγ).isTransitive _ hργ (hδρ d hd c hc)
    have hγi := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hγ
    refine (hshow G hG d c hc n hn k hk).trans (Iff.trans ?_
      (hshow G' hG'.generic d c hc n hn k hk).symm)
    rw [← coord_upTo (hc := hγi) hγT hG hcγ, ← hG'.low, coord_upTo hγT hG'.generic hcγ]
  -- The assigned set does not change.
  have hagree : ∀ p ∈ (full S).P, dom p ⊆ γ → (p ∈ G ↔ p ∈ G') := fun p hp hd ↦ by
    have hpγ := (poset_iff (S := S) hγ).mpr ⟨hp, hd⟩
    have h := Set.ext_iff.mp hG'.low p
    exact ⟨fun h' ↦ (h.mpr ⟨hpγ, h'⟩).2, fun h' ↦ (h.mp ⟨hpγ, h'⟩).2⟩
  obtain rfl : section_ F Y t = q' := by
    obtain ⟨hq1, hq2⟩ := sectionAt_iff.mp h2
    have key {y : ZFSet.{u}} (hy : y ∈ Y) := hkept hρ (insert (ZFSet.pair o y) t)
      (insert_mem (ground_stage hG hρ (pair_mem ho (trans hY hy))) htρ) (insert_subset hts hy)
      (isCountableIn_insert (hMW (pair_mem ho (trans hY hy))) htW htc)
    ext y
    constructor
    · intro h
      obtain ⟨hy, h⟩ := ZFSet.mem_sep.mp h
      exact (hq2 y hy).mpr (((key hy).1 ((hfam t htW hts y hy).1.mpr h)).mem hG hG'.generic hZ hσ₁
        hσ₁n hagree)
    · intro h
      have hy := hq1 h
      by_contra hno
      have h' := ((key hy).2 ((hfam t htW hts y hy).2.mpr fun h' ↦ hno (ZFSet.mem_sep.mpr
        ⟨hy, h'⟩))).mem hG hG'.generic hZ hσ₂ hσ₂n hagree
      exact hdisj' _ ((hq2 y hy).mp h) h'
  have hcut {τ a : ZFSet.{u}} (hτ : τ ∈ [σf, σx, σE]) (h : CutAt (val G' τ) δ a) :
      val G τ ∩ δ = a := by
    rw [cutAt_iff.mp h]
    ext s
    rw [ZFSet.mem_inter, ZFSet.mem_inter]
    exact and_congr_left fun hs ↦ hsame hτ hs
  obtain rfl := hcut (by simp) h3
  obtain rfl := hcut (by simp) h4
  -- The ordinal which is read after moving the filter.
  obtain rfl : ζ = ζ' := by
    refine decoded_unique hT (hgf hG'.generic hδ) (decodes_congr (fun n hn k hk ↦ ?_) hxd) h5
    have hsh {l : ZFSet.{u}} (h : ZFSet.pair n l ∈ x) : Tr (val G' ν) δ n l := by
      obtain ⟨T, hT', h'⟩ := hxr n l h
      exact (hshow G' hG'.generic δ γ hδγ n hn l
        (ZFSet.pair_mem_prod.mp (hxf.1 h)).2).mpr ⟨_, hG'.img T hT', h'⟩
    refine ⟨hsh, fun h ↦ ?_⟩
    obtain ⟨l, hl, -⟩ := hxf.2 n hn
    obtain ⟨m, -, -, hu⟩ := hgf hG'.generic hδ n hn
    rw [hu k hk h, ← hu l (ZFSet.pair_mem_prod.mp (hxf.1 hl)).2 (hsh hl)]
    exact hl
  rw [hcar] at h6
  exact h6 hKζ

end TopologyByExample.Forcing.Capturing
