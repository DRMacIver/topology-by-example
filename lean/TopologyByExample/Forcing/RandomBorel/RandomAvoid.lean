/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomBorel.HitIteration
public import TopologyByExample.Forcing.RandomBorel.RandomHits
import TopologyByExample.Forcing.FiniteNorm.Decide
import TopologyByExample.Forcing.Precaliber.Diagonal
import TopologyByExample.Forcing.Layer025
import TopologyByExample.Forcing.Layer026
import all TopologyByExample.Forcing.RandomBorel.HitThin
import all TopologyByExample.Forcing.RandomBorel.RandomOpen

/-!
# Coordinates at which guesses are unlikely

Let a table in the ground model name `ℵ₁` functions on `ω` in the random extension any two of which
differ from some coordinate on. Suppose that the ground model avoids sparse hit relations and that
`ℵ₁` functions on `ω` never form an unbounded family. Then there is a sequence of coordinates in
the ground model such that every name for a function is, at almost all of these coordinates, an
unlikely guess for all but countably many of the given functions: the probabilities that the guess
is correct are summable.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomTable

open TransitiveModel MeasureTheory Filter FilterMiller CccPrecaliber LaverHits

/-- The value at `n` of a function on `ω` in the model. -/
noncomputable def val (f : ZFSet.{u}) (n : ℕ) : ℕ := nt (apply f (en n))

section Functions

variable {N : Set ZFSet.{u}} [TransitiveModel N] {f : ZFSet.{u}}

theorem apply_eq_val (hf : f ∈ omegaFunsIn N) (n : ℕ) : apply f (zfNat n) = zfNat (val f n) :=
  (zfNat_nt (apply_mem_codomain (mem_omegaFunsIn.mp hf).2 (zfNat_mem_omega n))).symm

theorem pair_mem_iff_val (hf : f ∈ omegaFunsIn N) (n k : ℕ) :
    ZFSet.pair (en n) (en k) ∈ f ↔ val f n = k := by
  have h := isFunction_of_isFunc (mem_omegaFunsIn.mp hf).2
  constructor
  · intro hp
    exact zfNat_injective ((apply_eq_val hf n).symm.trans (apply_eq_of_mem h hp))
  · rintro rfl
    obtain ⟨y, hy, -⟩ := (mem_omegaFunsIn.mp hf).2.2 _ (en_mem_omega n)
    have := apply_eq_of_mem h hy
    rwa [← show apply f (en n) = en (val f n) from apply_eq_val hf n, this]

theorem term_val {t : (ℕ → ZFSet.{u}) → ZFSet.{u}} {b : (ℕ → ZFSet.{u}) → ℕ} (ht : DefTerm N t)
    (hb : FilterMiller.Term N b) : FilterMiller.Term N (fun ρ ↦ val (t ρ) (b ρ)) :=
  Term.ofDef (α := ℕ) (defTerm_apply ht (.en hb))

/-- A definable function on the natural numbers belongs to the model. -/
theorem exists_val_eq {h : ℕ → ℕ} (hh : FilterMiller.Term N (fun ρ ↦ h (de ℕ (ρ 0)))) :
    ∃ f ∈ omegaFunsIn N, ∀ n, val f n = h n := by
  have hd : Definable2 N (fun x y ↦ de ℕ y = h (de ℕ x)) := by
    have := Term.eq (Term.ofDef (α := ℕ) (.var 1)) hh
    exact this.of_iff fun _ _ ↦ Iff.rfl
  have hp (n k : ℕ) : ZFSet.pair (en n) (en k) ∈ ZFSet.pairSep (fun x y ↦ de ℕ y = h (de ℕ x))
      ZFSet.omega ZFSet.omega ↔ k = h n := by
    rw [pair_mem_pairSep]
    simp [en_mem_omega]
  have hf : ZFSet.pairSep (fun x y ↦ de ℕ y = h (de ℕ x)) ZFSet.omega ZFSet.omega ∈
      omegaFunsIn N := by
    refine mem_omegaFunsIn.mpr ⟨pairSep_mem hd omega_mem omega_mem, fun z hz ↦ ?_,
      fun x hx ↦ ?_⟩
    · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hx
      refine ⟨en (h n), (hp n _).mpr rfl, fun y hy ↦ ?_⟩
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp (pair_mem_pairSep.mp hy).2.1
      exact congrArg en ((hp n k).mp hy)
  exact ⟨_, hf, fun n ↦ (pair_mem_iff_val hf n _).mp ((hp n _).mpr rfl)⟩

theorem eventuallyLe_iff {g : ZFSet.{u}} (hf : f ∈ omegaFunsIn N) (hg : g ∈ omegaFunsIn N) :
    EventuallyLe f g ↔ ∃ m, ∀ n ≥ m, val f n ≤ val g n := by
  constructor
  · rintro ⟨m, hm, h⟩
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    refine ⟨m, fun n hn ↦ ?_⟩
    have := h _ (zfNat_mem_omega n) (zfNat_subset_iff.mpr hn)
    rwa [apply_eq_val hf, apply_eq_val hg, zfNat_subset_iff] at this
  · rintro ⟨m, h⟩
    refine ⟨_, zfNat_mem_omega m, fun n hn hmn ↦ ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    rw [apply_eq_val hf, apply_eq_val hg, zfNat_subset_iff]
    exact h n (zfNat_subset_iff.mp hmn)

/-- If `𝔟 > ℵ₁`, then `ℵ₁` definable functions have a common eventual bound. -/
theorem exists_eventual_bound (hb : ¬ BoundingNumberEqAleph1In N)
    {t : ZFSet.{u} → ZFSet.{u} → ℕ → ℕ}
    (ht : ∀ {a s : (ℕ → ZFSet.{u}) → ZFSet.{u}} {b : (ℕ → ZFSet.{u}) → ℕ}, DefTerm N a →
      DefTerm N s → FilterMiller.Term N b → FilterMiller.Term N (fun ρ ↦ t (a ρ) (s ρ) (b ρ))) :
    ∃ f ∈ omegaFunsIn N, ∀ a ∈ aleph1In N, ∀ ξ ∈ aleph1In N, ∃ m, ∀ l ≥ m, t a ξ l ≤ val f l := by
  have hW : aleph1In N ∈ N := aleph1In_mem
  let F := ZFSet.sep (fun f ↦ ∃ a ∈ aleph1In N, ∃ ξ ∈ aleph1In N, ∀ l : ℕ, val f l = t a ξ l)
    (omegaFunsIn N)
  have hF : F ∈ N := sep_mem_of_definable (by tvdef [term_val, ht]) omegaFunsIn_mem
  have hWW : ZFSet.prod (aleph1In N) (aleph1In N) ∈ N := prod_mem hW hW
  have hinj : HasInjectionIn N F (aleph1In N) := by
    refine hasInjectionIn_trans hF hWW hW ?_ (hasInjectionIn_prod_of_bounds hW
      isCardinalIn_aleph1In omega_subset_aleph1In hW hW (hasInjectionIn_refl hW)
      (hasInjectionIn_refl hW))
    obtain ⟨s, hs, hsf, hsR⟩ := Singular.select_rel hF hWW
      (R := fun f z ↦ ∃ a ∈ N, ∃ ξ ∈ N, z = ZFSet.pair a ξ ∧ ∀ l : ℕ, val f l = t a ξ l)
      (by tvdef [term_val, ht]) fun f hf ↦ by
        obtain ⟨-, a, ha, ξ, hξ, h⟩ := ZFSet.mem_sep.mp hf
        exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨ha, hξ⟩, a, trans hW ha, ξ, trans hW hξ, rfl, h⟩
    refine ⟨s, hs, hsf, fun f hf g hg z _ hfz hgz ↦ ?_⟩
    obtain ⟨a, -, ξ, -, rfl, h⟩ := hsR _ _ hfz
    obtain ⟨a', -, ξ', -, he, h'⟩ := hsR _ _ hgz
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    have hf := (ZFSet.mem_sep.mp hf).1
    have hg := (ZFSet.mem_sep.mp hg).1
    ext z
    have key {f g : ZFSet.{u}} (hf : f ∈ omegaFunsIn N) (hg : g ∈ omegaFunsIn N)
        (h : ∀ l, val f l = val g l) (hz : z ∈ f) : z ∈ g := by
      obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp ((mem_omegaFunsIn.mp hf).2.1 hz)
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hx
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hy
      exact (pair_mem_iff_val hg n k).mpr ((h n).symm.trans ((pair_mem_iff_val hf n k).mp hz))
    exact ⟨key hf hg fun l ↦ (h l).trans (h' l).symm, key hg hf fun l ↦ (h' l).trans (h l).symm⟩
  by_contra! hno
  refine hb ⟨F, hF, hinj, ZFSet.sep_subset, fun g hg ↦ ?_⟩
  obtain ⟨a, ha, ξ, hξ, h⟩ := hno g hg
  obtain ⟨f, hf, hfv⟩ := exists_val_eq (N := N) (h := t a ξ)
    (ht (.const (trans hW ha)) (.const (trans hW hξ)) (.ofDef (.var 0)))
  refine ⟨f, ZFSet.mem_sep.mpr ⟨hf, a, ha, ξ, hξ, hfv⟩, fun hle ↦ ?_⟩
  obtain ⟨m, hm⟩ := (eventuallyLe_iff hf hg).mp hle
  obtain ⟨l, hl, hlt⟩ := h m
  exact hlt.not_ge (hfv l ▸ hm l hl)

end Functions

/-! ### The sequence of coordinates -/

private theorem code_lt {F : Finset ℕ} {b : ℕ} (h : ∀ i ∈ F, i < b) : code F < 2 ^ b := by
  refine Nat.lt_pow_two_of_testBit _ fun i hi ↦ ?_
  by_contra hc
  rw [Bool.not_eq_false, ← mem_fs, fs_code] at hc
  exact (h i hc).not_ge hi

/-- The largest coordinate allowed by a value `k`: either `k` or a coordinate such that the bound at
the next one exceeds `k`. -/
private noncomputable def slow (β : ℕ → ℕ) (k : ℕ) : ℕ := sInf {i | k < β (i + 1) ∨ k ≤ i}

private theorem slow_spec (β : ℕ → ℕ) (k : ℕ) (h : β 0 ≤ k) : β (slow β k) ≤ k := by
  rcases hs : slow β k with _ | i
  · exact h
  · by_contra! hlt
    have : slow β k ≤ i := Nat.sInf_le (.inl hlt)
    omega

private theorem exists_le_slow (β : ℕ → ℕ) (m : ℕ) : ∃ N, ∀ k ≥ N, m ≤ slow β k := by
  refine ⟨m + ∑ i ∈ Finset.range m, β (i + 1), fun k hk ↦ ?_⟩
  by_contra! hlt
  have hm : slow β k ∈ {i | k < β (i + 1) ∨ k ≤ i} := Nat.sInf_mem ⟨k, .inr le_rfl⟩
  have h1 := Finset.single_le_sum (f := fun i ↦ β (i + 1)) (fun _ _ ↦ Nat.zero_le _)
    (Finset.mem_range.mpr hlt)
  rcases hm with h | h <;> omega

variable {M : CTM.{u}} {κ : ZFSet.{u}} {hκ : κ ∈ M.carrier} {hω : ZFSet.omega ⊆ κ}
  {E p₀ ee : ZFSet.{u}}

/-- **Coordinates at which guesses are unlikely.** -/
theorem exists_unlikely (H : Names hκ hω E p₀ ee (aleph1In M.carrier))
    (hP : HitAvoidanceIn M.carrier) (hb : ¬ BoundingNumberEqAleph1In M.carrier) :
    ∃ f ∈ omegaFunsIn M.carrier, ∀ a ∈ aleph1In M.carrier,
      Avoids M.carrier ee (aleph1In M.carrier) a p₀ → ∀ q, ∀ g : ℕ → ZFSet.{u},
      DefTerm M.carrier (fun ρ ↦ g (de ℕ (ρ 0))) →
      (∀ n, IsGuess (randomPoset M.carrier κ hκ hω) ee (aleph1In M.carrier) a q (g n)) →
      ∃ C ∈ M.carrier, C ⊆ aleph1In M.carrier ∧ HasInjectionIn M.carrier C ZFSet.omega ∧
        ∀ ξ ∈ aleph1In M.carrier, ξ ∉ C → ∃ m, ∀ n ≥ m, coinMeasure.real (randomSet p₀ ∩
          Correct (randomPoset M.carrier κ hκ hω).P E ξ (val f n) q (g n)) < (2 ^ n : ℝ)⁻¹ := by
  set W := aleph1In M.carrier with hWdef
  have hW : W ∈ M.carrier := aleph1In_mem
  have hE := H.E_mem
  have hp := trans (ForcingPoset.P_mem _) H.p_mem
  have hee := H.ee_mem
  obtain ⟨ev, -, hev, -, hinj, -⟩ := exists_coordinates (M := M.carrier)
  have hT {t s : (ℕ → ZFSet.{u}) → ZFSet.{u}} {b c : (ℕ → ZFSet.{u}) → ℕ}
      (ht : DefTerm M.carrier t) (hs : DefTerm M.carrier s) (hb : FilterMiller.Term M.carrier b)
      (hc : FilterMiller.Term M.carrier c) :=
    term_typeCode (hκ := hκ) (hω := hω) hE hp hee hev ht hs hb hc
  have hfst {b : (ℕ → ZFSet.{u}) → ℕ} (hb : FilterMiller.Term M.carrier b) :
      FilterMiller.Term M.carrier (fun ρ ↦ (b ρ).unpair.1) := Term.fst (Term.dec (α := ℕ × ℕ) hb)
  have hsnd {b : (ℕ → ZFSet.{u}) → ℕ} (hb : FilterMiller.Term M.carrier b) :
      FilterMiller.Term M.carrier (fun ρ ↦ (b ρ).unpair.2) := Term.snd (Term.dec (α := ℕ × ℕ) hb)
  obtain ⟨u, hu, hub⟩ := exists_eventual_bound hb
    (t := fun a ξ l ↦ typeCode hκ hω ev E p₀ ee a ξ (l.unpair.1 + 3) l.unpair.2)
    fun ha hs hb ↦ hT ha hs (hfst hb).succ.succ.succ (hsnd hb)
  have huM := (mem_omegaFunsIn.mp hu).1
  -- the bound for the codes of the sets of types, and the slow coordinates
  let β (n k : ℕ) : ℕ := 2 ^ (val u (Nat.pair n k) + 1)
  have hβ {b c : (ℕ → ZFSet.{u}) → ℕ} (hb : FilterMiller.Term M.carrier b)
      (hc : FilterMiller.Term M.carrier c) : FilterMiller.Term M.carrier (fun ρ ↦ β (b ρ) (c ρ)) :=
    .pow (.const 2) (term_val (.const huM) (.natPair hb hc)).succ
  let σ (n k : ℕ) : ℕ := slow (β n) k
  have hσ {b c : (ℕ → ZFSet.{u}) → ℕ} (hb : FilterMiller.Term M.carrier b)
      (hc : FilterMiller.Term M.carrier c) :
      FilterMiller.Term M.carrier (fun ρ ↦ σ (b ρ) (c ρ)) :=
    term_sInf (V := fun ρ i ↦ c ρ < β (b ρ) (i + 1) ∨ c ρ ≤ i) (by tvdef [hb, hc, hβ])
  -- the family of hit relations
  let FF := ZFSet.sep (fun z ↦ ∃ a ∈ M.carrier, ∃ ξ ∈ M.carrier, ∃ n k i : ℕ,
    z = ZFSet.pair a (ZFSet.pair (en n) (ZFSet.pair ξ (ZFSet.pair (en k) (en i)))) ∧
      Hit hκ hω ev E p₀ ee W a n ξ (σ n k) i)
    (ZFSet.prod W (ZFSet.prod ZFSet.omega (ZFSet.prod W (ZFSet.prod ZFSet.omega ZFSet.omega))))
  have hFF : FF ∈ M.carrier := sep_mem_of_definable
    (by tvdef [hσ, definable_hit hE hp hee hW hev, DefTerm.en])
    (prod_mem hW (prod_mem omega_mem (prod_mem hW (prod_mem omega_mem omega_mem))))
  have hmem {a ξ : ZFSet.{u}} (ha : a ∈ W) (hξ : ξ ∈ W) (n k i : ℕ) :
      Hits (member W FF a) (zfNat n) ξ (zfNat k) (zfNat i) ↔
        Hit hκ hω ev E p₀ ee W a n ξ (σ n k) i := by
    have h1 : ZFSet.pair (en n) (ZFSet.pair ξ (ZFSet.pair (en k) (en i))) ∈
        ZFSet.prod ZFSet.omega (ZFSet.prod W (ZFSet.prod ZFSet.omega ZFSet.omega)) := by
      simp [en_mem_omega, hξ]
    change ZFSet.pair (en n) (ZFSet.pair ξ (ZFSet.pair (en k) (en i))) ∈ member W FF a ↔ _
    rw [member, ZFSet.mem_sep, and_iff_right h1, ZFSet.mem_sep,
      and_iff_right (ZFSet.pair_mem_prod.mpr ⟨ha, h1⟩)]
    constructor
    · rintro ⟨a', -, ξ', -, n', k', i', h, hh⟩
      simp only [ZFSet.pair_inj, en_injective.eq_iff] at h
      obtain ⟨rfl, rfl, rfl, rfl, rfl⟩ := h
      exact hh
    · exact fun h ↦ ⟨a, trans hW ha, ξ, trans hW hξ, n, k, i, rfl, h⟩
  have hsparse (a : ZFSet.{u}) (ha : a ∈ W) : IsSparse (member W FF a) W := by
    intro n hn
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    refine ⟨2 ^ (n + 2) + 1, fun F hF hc ↦ ?_⟩
    obtain ⟨N₀, hN₀⟩ := exists_not_hit (ev := ev) H a n F hF hc
    obtain ⟨N, hN⟩ := exists_le_slow (β n) N₀
    refine ⟨N, fun k hk i hi ↦ ?_⟩
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨ξ, hξ, h⟩ := hN₀ _ (hN k hk) i
    exact ⟨ξ, hξ, fun h' ↦ h ((hmem ha (hF ξ hξ) n k i).mp h')⟩
  obtain ⟨b, hbω, hbv⟩ := exists_val_eq (N := M.carrier) (h := fun n ↦ β n 0)
    (hβ (.ofDef (.var 0)) (.const 0))
  obtain ⟨r, hr, hbr, hrC⟩ := hP FF hFF ZFSet.sep_subset hsparse b hbω
  have hrM := (mem_omegaFunsIn.mp hr).1
  obtain ⟨f, hf, hfv⟩ := exists_val_eq (N := M.carrier) (h := fun n ↦ σ n (val r n))
    (hσ (.ofDef (.var 0)) (term_val (.const hrM) (.ofDef (.var 0))))
  have hfM := (mem_omegaFunsIn.mp hf).1
  refine ⟨f, hf, fun a ha hav q g hg hG ↦ ?_⟩
  have hq := trans (ForcingPoset.P_mem _) (hG 0).1
  have hgM (n : ℕ) : g n ∈ M.carrier := by
    have := hg.mem (fun _ ↦ en n) fun _ ↦ trans omega_mem (en_mem_omega n)
    simpa using this
  have hg' {b : (ℕ → ZFSet.{u}) → ℕ} (hb : FilterMiller.Term M.carrier b) :
      DefTerm M.carrier (fun ρ ↦ g (b ρ)) := by
    have h : Definable2 M.carrier (fun y n ↦ y = g (de ℕ n)) := hg.graph
    have := DefTerm.app1 (F := fun n ↦ g (de ℕ n)) h (fun n _ ↦ hgM _) (DefTerm.en hb)
    simpa using this
  have haM := trans hW ha
  -- the sets of the types for which the guess is likely
  let S (n : ℕ) : Finset ℕ := by
    classical
    exact (Finset.range (val u (Nat.pair n (val f n)) + 1)).filter fun c ↦ ∀ η ∈ W,
      typeCode hκ hω ev E p₀ ee a η (n + 3) (val f n) = c →
        Likely hκ hω E p₀ η n (val f n) q (g n)
  have hS (n c : ℕ) : c ∈ S n ↔ c < val u (Nat.pair n (val f n)) + 1 ∧ ∀ η ∈ W,
      typeCode hκ hω ev E p₀ ee a η (n + 3) (val f n) = c →
        Likely hκ hω E p₀ η n (val f n) q (g n) := by simp [S]
  obtain ⟨i, hi, hiv⟩ := exists_val_eq (N := M.carrier) (h := fun n ↦ code (S n)) (by
    refine .code (.finset ?_)
    simp only [hS]
    tvdef [hT, hg', term_val, definable_likely hE hp])
  obtain ⟨C, hC, hCW, hCc, hCr⟩ := hrC a ha i hi
  refine ⟨C, hC, hCW, hCc, fun ξ hξ hξC ↦ ?_⟩
  obtain ⟨m₁, hm₁, h₁⟩ := hCr ξ hξ hξC
  obtain ⟨m₁, rfl⟩ := mem_omega_iff.mp hm₁
  obtain ⟨m₂, h₂⟩ := (eventuallyLe_iff hbω hr).mp hbr
  obtain ⟨m₃, h₃⟩ := hub a ha ξ hξ
  refine ⟨max m₁ (max m₂ m₃), fun n hn ↦ ?_⟩
  simp only [ge_iff_le, max_le_iff] at hn
  by_contra! hlt
  have hle : val i n ≤ val r n := by
    have h4 : code (S n) < β n (val f n) := code_lt fun c hc ↦ ((hS n c).mp hc).1
    have h5 := slow_spec (β n) (val r n) (hbv n ▸ h₂ n hn.2.1)
    rw [hiv]
    refine h4.le.trans ?_
    rw [hfv]
    exact h5
  have h6 := h₁ _ (zfNat_mem_omega n) (zfNat_subset_iff.mpr hn.1) (by
    rw [apply_eq_val hi, apply_eq_val hr]
    exact zfNat_subset_iff.mpr hle)
  rw [apply_eq_val hi, apply_eq_val hr, hmem ha hξ, ← show val f n = σ n (val r n) from hfv n,
    hiv] at h6
  refine h6 ⟨?_, q, hq, g n, hgM n, hG n, fun η hη h ↦ ?_⟩
  · rw [fs_code, hS]
    refine ⟨Nat.lt_succ_of_le ?_, fun η hη h ↦ likely_of_typeCode_eq H hav (hinj a ha) (hG n)
      (hgM n) hξ hη h.symm hlt⟩
    have := h₃ (Nat.pair n (val f n)) (hn.2.2.trans (Nat.left_le_pair _ _))
    simpa using this
  · rw [fs_code, hS] at h
    exact h.2 η hη rfl

end TopologyByExample.Forcing.RandomTable
