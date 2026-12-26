/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SouslinFree.Countable.ProperStep
public import TopologyByExample.Forcing.CountableTightness.Step
import TopologyByExample.Forcing.NoNewReals.Chain
import TopologyByExample.Forcing.TreePoset.Fusion

/-!
# The poset for a tame family of spaces is totally proper

Let `h : K₁ ≅ K₂` be an isomorphism of countable elementary submodels which fixes the poset. We
build a decreasing sequence of conditions `pₙ ∈ K₁` together with a decreasing sequence of zones
`Tₙ`, such that `pₙ₊₁` meets a given dense set and all its new points are in `Tₙ`. For each promise
`f` of some `pₘ` a later zone is contained in uncountably many boxes of `f` which contain all
points added so far, and the image of the zone is contained in uncountably many boxes of `h f`. At
each index of a submodel a later zone is separated from one of the closed sets. So the sequence has
a lower bound, which is also below the images `h pₙ`. Hence the poset is totally proper, and it
satisfies Shelah's isomorphism condition.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.SpacePromise

open TransitiveModel TreePoset PPointLimit ProperIteration
open FarRelationRows (fst snd sup ht pro fst_pair snd_pair fst_mem snd_mem sup_mem ht_mem pro_mem
  definable_fst definable_snd definable_sup definable_ht definable_pro definable_apply)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X U A : ZFSet.{u}}
variable {K K₁ K₂ T T' ζ a' b e f h i j p q r s t u x y z γ θ Φ : ZFSet.{u}}

namespace Tame

variable (S : Tame V X U A)

include S

/-- The restrictions of the second component of a pair are definable from the pair. -/
private theorem definable_restr (hs : s ∈ V) : Definable2 V fun t g : ZFSet.{u} ↦
    g = restr V X U (snd t) s (sup (fst t)) := by
  have h : Definable2 V fun t g : ZFSet.{u} ↦
      (∀ e ∈ g, e ∈ snd t ∧ Within V X U s (sup (fst t)) (snd e)) ∧
        ∀ e ∈ snd t, Within V X U s (sup (fst t)) (snd e) → e ∈ g := by
    zfdef [S.definable_within, definable_snd, definable_sup, definable_fst] <;>
      first | exact fun _ ↦ snd_mem | exact fun _ ↦ sup_mem | exact fun _ ↦ fst_mem
  refine h.of_iff fun ρ _ ↦ ⟨fun ⟨h, h'⟩ ↦ ZFSet.ext fun e ↦ ⟨fun he ↦ mem_restr.mpr (h e he),
    fun he ↦ h' e (mem_restr.mp he).1 (mem_restr.mp he).2⟩, fun h ↦ ?_⟩
  change ρ 1 = _ at h
  exact ⟨fun _ he ↦ mem_restr.mp (h ▸ he), fun _ he hw ↦ h ▸ mem_restr.mpr ⟨he, hw⟩⟩

/-- **Total properness together with the isomorphism condition.** Below each condition `p` of `K₁`
there is a condition which is below a member of each dense set of `K₁` and below its image. -/
theorem exists_master (H : IsoPair V θ K₁ K₂ h) (hP : conds V X U A ∈ K₁)
    (hh : apply h (conds V X U A) = conds V X U A) (hL : S.poset.le ∈ K₁)
    (hhL : apply h S.poset.le = S.poset.le) (hp : p ∈ conds V X U A) (hpK : p ∈ K₁) :
    ∃ q, S.poset.Le q p ∧ ∀ D ∈ K₁, D ⊆ conds V X U A → S.poset.IsDense D →
      ∃ r ∈ D, r ∈ K₁ ∧ S.poset.Le q r ∧ S.poset.Le q (apply h r) := by
  have hK := H.model₁
  have hK' := H.model₂
  have hKV := H.left.1
  have hKV' := H.right.1
  have hX := S.index_mem
  have hhV := H.map_mem
  have hC := cells_mem (V := V) hX
  have h1 := aleph1In_mem (M := V)
  obtain ⟨F, -⟩ := fixes_of_conds H hP hh hp hpK
  obtain ⟨ζ, Z, hZ⟩ := exists_heights hK ⟨p, hpK⟩
  obtain ⟨T₀, hT₀, hT₀g⟩ := S.exists_first hK F.index_mem Z
  obtain ⟨G, hGV, -, s, v, hran, hsA, hs0, hsR, hv⟩ := exists_run (S.stages_mem hKV Z.mem)
    (mem_stages.mpr ⟨hp, hT₀, hpK, hT₀g⟩) hKV H.left.2.1 hpK (S.definable_step hKV hhV)
    fun z hz x hx ↦ S.exists_step H hP hh hL hhL Z hZ hz hx
  -- the components of the run
  have hc (n) : ∃ p T, s n = ZFSet.pair p T ∧ p ∈ conds V X U A ∧ p ∈ K₁ ∧
      Good V X U A K₁ ζ T := by
    obtain ⟨p, hp, T, -, he, hpK, hT⟩ := ZFSet.mem_pairSep.mp (hsA n)
    exact ⟨p, T, he, hp, hpK, hT⟩
  choose P T hs hPc hPK hTg using hc
  have hstep (n) := hsR n
  simp only [Step, hs, fst_pair, snd_pair] at hstep
  obtain ⟨hP0, -⟩ := ZFSet.pair_inj.mp ((hs 0).symm.trans hs0)
  have hle {m n : ℕ} (hmn : m ≤ n) : CondLe V X U A (P n) (P m) := by
    induction n, hmn using Nat.le_induction with
    | base => exact .refl
    | succ n _ ih => exact (hstep n).1.1.trans ih
  have hmap (n) := (fixes_of_conds H hP hh (hPc n) (hPK n)).2
  have hsupm (n) {j x} : ZFSet.pair j x ∈ sup (apply h (P n)) ↔
      ∃ i ∈ K₁, i ∈ X ∧ ZFSet.pair i x ∈ sup (P n) ∧ apply h i = j := by
    rw [(hmap n).2.1]
    exact F.mem_map hX (mem_conds (hPc n)).1 (Spaces.pars_mem_model hK (hPc n) (hPK n)).2.2.1
  -- the points of the lower bound
  let s' := ZFSet.sep (fun e ↦ ∃ x ∈ ran G, e ∈ sup (fst x) ∨ e ∈ sup (apply h (fst x)))
    (cells V X)
  let t' := ZFSet.sep (fun e ↦ ∃ x ∈ ran G, e ∈ ht (fst x) ∨ e ∈ ht (apply h (fst x)))
    (cells V X)
  have hGr := ran_mem hGV
  have hs'V : s' ∈ V := sep_mem_of_definable (by
    zfdef [definable_sup, definable_fst, definable_apply hhV] <;>
      first | exact fun _ ↦ sup_mem | exact fun _ ↦ fst_mem | exact fun _ ↦ apply_mem hhV) hC
  have ht'V : t' ∈ V := sep_mem_of_definable (by
    zfdef [definable_ht, definable_fst, definable_apply hhV] <;>
      first | exact fun _ ↦ ht_mem | exact fun _ ↦ fst_mem | exact fun _ ↦ apply_mem hhV) hC
  have hcP (n) := mem_conds (hPc n)
  have hcP' (n) := mem_conds (hmap n).1
  have hs' {e} : e ∈ s' ↔ ∃ n, e ∈ sup (P n) ∨ e ∈ sup (apply h (P n)) := by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, x, hx, h⟩
      obtain ⟨n, rfl⟩ := (hran x).mp hx
      rw [hs, fst_pair] at h
      exact ⟨n, h⟩
    · rintro ⟨n, h⟩
      refine ⟨h.elim (((mem_ctbl hC).mp (hcP n).1).2.1 ·) (((mem_ctbl hC).mp (hcP' n).1).2.1 ·),
        s n, (hran _).mpr ⟨n, rfl⟩, ?_⟩
      rwa [hs, fst_pair]
  have ht' {e} : e ∈ t' ↔ ∃ n, e ∈ ht (P n) ∨ e ∈ ht (apply h (P n)) := by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, x, hx, h⟩
      obtain ⟨n, rfl⟩ := (hran x).mp hx
      rw [hs, fst_pair] at h
      exact ⟨n, h⟩
    · rintro ⟨n, h⟩
      refine ⟨h.elim (((mem_ctbl hC).mp (hcP n).2.1).2.1 ·)
        (((mem_ctbl hC).mp (hcP' n).2.1).2.1 ·), s n, (hran _).mpr ⟨n, rfl⟩, ?_⟩
      rwa [hs, fst_pair]
  have hUV : K₁ ∪ K₂ ∈ V := union_mem hKV hKV'
  have hUc := isCountableIn_union hKV hKV' H.left.2.1 H.right.2.1
  have hmod (n) := (Spaces.pars_mem_model hK (hPc n) (hPK n)).2.2
  have hmod' (n) := (Spaces.pars_mem_model hK' (hmap n).1 (H.image (hPK n))).2.2
  have hsK (n) := hK.countable_subset (hmod n).1 ((mem_ctbl hC).mp (hcP n).1).2.2
  have hsK' (n) := hK'.countable_subset (hmod' n).1 ((mem_ctbl hC).mp (hcP' n).1).2.2
  have hs'U : s' ⊆ K₁ ∪ K₂ := fun e he ↦ by
    obtain ⟨n, h | h⟩ := hs'.mp he
    exacts [ZFSet.mem_union.mpr (.inl (hsK n h)), ZFSet.mem_union.mpr (.inr (hsK' n h))]
  have ht'U : t' ⊆ K₁ ∪ K₂ := fun e he ↦ by
    obtain ⟨n, h | h⟩ := ht'.mp he
    · exact ZFSet.mem_union.mpr (.inl (hK.countable_subset (hmod n).2.1
        ((mem_ctbl hC).mp (hcP n).2.1).2.2 h))
    · exact ZFSet.mem_union.mpr (.inr (hK'.countable_subset (hmod' n).2.1
        ((mem_ctbl hC).mp (hcP' n).2.1).2.2 h))
  -- the two chains
  have hstepk {n f} (hf : f ∈ pro (P n)) : ∃ m ≥ n, Kept V X U f (P m) (P n) (T m) ∧
      Kept V X U (apply h f) (apply h (P m)) (apply h (P n)) (mv V X h (T m)) := by
    have hfK := hK.countable_subset (hmod n).2.2 ((mem_ctbl S.proms_mem).mp (hcP n).2.2.1).2.2 hf
    obtain ⟨m, hnm, hvm⟩ := hv _ (hK.pair (hPK n) hfK) n
    exact ⟨m + 1, by omega, (hstep m).2.2.1 (P n) (hPc n) f hf hvm (hle hnm.le)⟩
  have C₁ : Chain V X U A K₁ s' P T :=
    { cond := hPc
      model := hPK
      le := fun n ↦ (hstep n).1.1
      new := fun n ↦ (hstep n).1.2.2
      anti := fun n ↦ (hstep n).1.2.1
      kept := fun n f hf ↦ let ⟨m, hm, h, _⟩ := hstepk hf; ⟨m, hm, h⟩
      apart := fun i hi hiK ↦ by
        obtain ⟨m, -, hvm⟩ := hv i hiK 0
        exact ⟨m + 1, ((hvm ▸ (hstep m).2.2.2) hi).1⟩
      sub := fun n e he ↦ hs'.mpr ⟨n, .inl he⟩
      cov := fun i hi x hx ↦ by
        obtain ⟨n, hn | hn⟩ := hs'.mp hx
        · exact ⟨n, hn⟩
        · have hi2 := (hK'.unpair (hsK' n hn)).1
          obtain ⟨j, hj, hjX, hjx, he⟩ := (hsupm n).mp hn
          have hiX := he ▸ (F.map_index hj).mp hjX
          obtain rfl := H.inj hi hj ((F.index_eq S hiX hi hi2).trans he.symm)
          exact ⟨n, hjx⟩ }
  have C₂ : Chain V X U A K₂ s' (fun n ↦ apply h (P n)) (fun n ↦ mv V X h (T n)) :=
    { cond := fun n ↦ (hmap n).1
      model := fun n ↦ H.image (hPK n)
      le := fun n ↦ S.map_le H hL hhL (hPc n) (hPK n) (hPc _) (hPK _) (hstep n).1.1
      new := fun n e he hn ↦ by
        obtain ⟨j, hj, x, hx, rfl⟩ := ZFSet.mem_prod.mp (((mem_ctbl hC).mp (hcP' _).1).2.1 he)
        obtain ⟨i, hi, hiX, hix, hij⟩ := (hsupm _).mp he
        exact pair_mem_mv.mpr ⟨hj, hx, i, hiX, (hstep n).1.2.2 _ hix fun h ↦
          hn ((hsupm n).mpr ⟨i, hi, hiX, h, hij⟩), hij⟩
      anti := fun n e he ↦ by
        obtain ⟨j, -, x, -, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp he).1
        obtain ⟨h2, h3, i, hi, h4, h5⟩ := pair_mem_mv.mp he
        exact pair_mem_mv.mpr ⟨h2, h3, i, hi, (hstep n).1.2.1 h4, h5⟩
      kept := fun n f hf ↦ by
        rw [(hmap n).2.2.2, H.mem_image (hmod n).2.2
          ((mem_ctbl S.proms_mem).mp (hcP n).2.2.1).2.2] at hf
        obtain ⟨g, hg, rfl⟩ := hf
        obtain ⟨m, hm, -, h⟩ := hstepk hg
        exact ⟨m, hm, h⟩
      apart := fun j hj hjK ↦ by
        obtain ⟨i, hi, rfl⟩ := H.preimage hjK
        obtain ⟨m, -, hvm⟩ := hv i hi 0
        exact ⟨m + 1, ((hvm ▸ (hstep m).2.2.2) ((F.map_index hi).mpr hj)).2⟩
      sub := fun n e he ↦ hs'.mpr ⟨n, .inr he⟩
      cov := fun i hi x hx ↦ by
        obtain ⟨n, hn | hn⟩ := hs'.mp hx
        · have hi1 := (hK.unpair (hsK n hn)).1
          have hiX := (ZFSet.pair_mem_prod.mp (((mem_ctbl hC).mp (hcP n).1).2.1 hn)).1
          exact ⟨n, (hsupm n).mpr ⟨i, hi1, hiX, hn, F.index_eq S hiX hi1 hi⟩⟩
        · exact ⟨n, hn⟩ }
  -- the promises of the lower bound
  let B := ZFSet.prod (K₁ ∪ K₂) (K₁ ∪ K₂)
  have hBV : B ∈ V := prod_mem hUV hUV
  let Φ := ZFSet.sep (fun g ↦ ∃ t ∈ B, g = restr V X U (snd t) s' (sup (fst t))) (proms V X U A)
  have hres := S.definable_restr hs'V
  have hΦV : Φ ∈ V := sep_mem_of_definable (by zfdef [hres]) S.proms_mem
  have hΦc : IsCountableIn V Φ := by
    obtain ⟨Y, hY, hYc, hYm⟩ := NoNewReals.exists_countable_image hres hBV
      (isCountableIn_prod hUV hUV hUc hUc) fun t ht ↦
        ⟨_, ⟨S.restr_mem (snd_mem (trans hBV ht)) hs'V (sup_mem (fst_mem (trans hBV ht))), rfl⟩,
          fun y hy ↦ hy.2⟩
    exact isCountableIn_of_subset hΦV hY (fun g hg ↦ (hYm g).mpr ⟨trans hΦV hg,
      (ZFSet.mem_sep.mp hg).2⟩) hYc
  have hkey {K Q R} (C : Chain V X U A K s' Q R) (hK : Model V θ K) (hKU : K ⊆ K₁ ∪ K₂) (n)
      {f} (hf : f ∈ pro (Q n)) : restr V X U f s' (sup (Q n)) ∈ Φ := by
    obtain ⟨-, hfs, hfc⟩ := (mem_ctbl S.proms_mem).mp (mem_conds (C.cond n)).2.2.1
    have hfK := hK.countable_subset (Spaces.pars_mem_model hK (C.cond n) (C.model n)).2.2.2.2 hfc hf
    obtain ⟨hfV, h2, ⟨w, hw, hfw⟩, -⟩ := (mem_proms hX).mp (hfs hf)
    exact ZFSet.mem_sep.mpr ⟨(mem_proms hX).mpr ⟨S.restr_mem hfV hs'V
      ((mem_ctbl hC).mp (mem_conds (C.cond n)).1).1, fun _ h ↦ h2 (restr_subset h),
        ⟨w, hw, fun z hz b hb h ↦ hfw z hz b hb (restr_subset h)⟩,
          (C.promise S.toSpaces hK n hf).2⟩,
          ZFSet.pair (Q n) f, ZFSet.pair_mem_prod.mpr ⟨hKU (C.model n), hKU hfK⟩,
            by rw [snd_pair, fst_pair]⟩
  -- the lower bound
  have hq : cond X U A s' t' Φ ∈ conds V X U A := by
    refine mk_mem.mpr ⟨(mem_ctbl hC).mpr ⟨hs'V, ZFSet.sep_subset, isCountableIn_of_subset hs'V hUV
      hs'U hUc⟩, (mem_ctbl hC).mpr ⟨ht'V, ZFSet.sep_subset, isCountableIn_of_subset ht'V hUV
        ht'U hUc⟩, (mem_ctbl S.proms_mem).mpr ⟨hΦV, ZFSet.sep_subset, hΦc⟩, fun i hi ↦ ?_⟩
    by_cases h2 : i ∈ K₁
    · exact C₁.small S.toSpaces hi h2
    by_cases h3 : i ∈ K₂
    · exact C₂.small S.toSpaces hi h3
    refine ⟨∅, omega_subset_aleph1In ZFSet.omega_zero, fun x hx _ ↦ ?_⟩
    obtain ⟨γ, hγ, h4⟩ := S.cover i hi x hx
    refine ⟨γ, hγ, h4, fun y _ hy ↦ ?_⟩
    rcases ZFSet.mem_union.mp (hs'U hy) with h5 | h5
    exacts [(h2 (hK.unpair h5).1).elim, (h3 (hK'.unpair h5).1).elim]
  have hqP (n) : CondLe V X U A (cond X U A s' t' Φ) (P n) :=
    C₁.lower hX hK n (fun e he ↦ ht'.mpr ⟨n, .inl he⟩) fun f hf ↦
      hkey C₁ hK (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) n hf
  have hqP' (n) : CondLe V X U A (cond X U A s' t' Φ) (apply h (P n)) :=
    C₂.lower hX hK' n (fun e he ↦ ht'.mpr ⟨n, .inr he⟩) fun f hf ↦
      hkey C₂ hK' (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) n hf
  refine ⟨_, S.le_iff.mpr ⟨hq, hp, hP0 ▸ hqP 0⟩, fun D hD hDs hd ↦ ?_⟩
  obtain ⟨n, -, hn⟩ := hv D hD 0
  obtain ⟨r, hr, hrK, hle'⟩ := (hstep n).2.1 (hn ▸ ⟨hDs, fun a ha ↦ by
    obtain ⟨b, hb, h⟩ := hd a ha
    exact ⟨b, hb, (S.le_iff.mp h).2.2⟩⟩)
  rw [hn] at hr
  have hrc := hDs hr
  exact ⟨r, hr, hrK, S.le_iff.mpr ⟨hq, hrc, (hqP (n + 1)).trans hle'⟩,
    S.le_iff.mpr ⟨hq, (fixes_of_conds H hP hh hrc hrK).2.1, (hqP' (n + 1)).trans
      (S.map_le H hL hhL hrc hrK (hPc _) (hPK _) hle')⟩⟩

/-- **The poset is totally proper.** -/
theorem totallyProper : RowHitting.TotallyProper V S.poset := by
  intro θ hθ hr hl _ N hN hP hL p hp hpN
  obtain ⟨i, I, hI⟩ := IsoPair.refl hθ hr hl hN
  obtain ⟨q, hq, h⟩ := S.exists_master I hP (hI _ hP) hL (hI _ hL) hp hpN
  exact ⟨q, hq, fun D hD hDs hd ↦
    let ⟨r, h1, h2, h3, _⟩ := h D hD hDs hd
    ⟨r, h1, h2, h3⟩⟩

/-- **The poset satisfies the isomorphism condition.** -/
theorem isPicIn : IsPicIn V S.poset := by
  intro θ K₁ K₂ h H _ hP hL hhP hhL p hp hpK
  obtain ⟨q, hq, hD⟩ := S.exists_master H hP hhP hL hhL hp hpK
  let F : Set ZFSet.{u} := {r | S.poset.Le q r ∧ S.poset.Le q (apply h r)}
  have hF (D) (hDK : D ∈ K₁) (hs : D ⊆ S.poset.P) (hd : S.poset.IsDense D) :
      ∃ p ∈ F, p ∈ D ∧ p ∈ K₁ :=
    let ⟨r, h1, h2, h3, h4⟩ := hD D hDK hs hd
    ⟨r, ⟨h3, h4⟩, h1, h2⟩
  exact ⟨q, hq, generic_of_filter hq.mem_left hF fun _ h ↦ h.1,
    moves_of_filter H hP hL hhL hF (fun _ h ↦ h.1) fun _ h ↦ h.2⟩

end Tame

end TopologyByExample.Forcing.SpacePromise
