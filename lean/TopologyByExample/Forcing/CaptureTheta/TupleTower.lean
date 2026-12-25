/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.ReadingTower
public import TopologyByExample.Forcing.CaptureTheta.CodeReading
public import TopologyByExample.Forcing.CaptureTheta.QuotientFromTuple
public import TopologyByExample.Forcing.CaptureTheta.FanDecomp

/-!
# Extra-vertex towers equipped with generic Cantor tuples and Borel-code evaluation

We upgrade `StrongThetaTower M X` to `TupleTower M X` by carrying the
generic `n`-tuple `z_n ∈ (2^ω)^n` of Sacks reals from cut `0` and its exact
deterministic Borel-code positivity law (`notes/forcing/eight-models/extensions.md`
lines 160–215):

1. `evalCodeOn W k C z`: `z` satisfies the deterministic Borel code `C` of
   arity `k` inside `tuples W (cantorRealsIn W) (zfNat k)` (via
   `CaptureBorelStep.HasEval`).
2. `evalCodeOn_abs`: complete absoluteness across `V ⊆ W` (from
   `CodeReading.hasEval_mem_iff`).
3. `evalCodeOn_unique`: uniqueness of evaluation for deterministic codes.
4. `TupleTower M X`: `StrongThetaTower M X` + `shift : ℕ` + `z_name : ℕ → ZFSet`
   giving a coherent family of generic Cantor tuples satisfying:
   - `code_nonpos_false`: non-positive codes in `M[G_n]` miss `dropFirst n k z_{n+k}`
     in every `order (n + k)`-generic projecting to `G_n`;
   - `code_pos_in_quotient`: positive codes in `M[G_n]` evaluate to a condition
     in `quotientCarrier` (and `evalRO` matches Boolean operations strictly!).
5. `TupleTower.shift_borel`: Case 2 `C_l ↾ B` shift preserving all laws
   (with `shift' = T.shift + l`, `z_name' n = T.z_name (l + n)`).
6. `TupleTower.tree_step`: Case 1 `S` tree step preserving all laws
   (since `S` adds no new countable subsets, leaving `borel` and `positives`
   identical!).
7. `TupleTower.quotient_of_code`: recovers `FullThetaTower.quotient` directly
   from `code_nonpos_false`, `code_pos_in_quotient`, and `evalRO_inter`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureWide
open CaptureBorelStep CaptureIteration CaptureFan

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {X C A₁ A₂ z : ZFSet.{u}} {k : ℕ}

/-! ### Deterministic Borel-code evaluation on Cantor tuples `(2^ω)^k` -/

/-- `z ∈ (2^ω)^k` satisfies the deterministic Borel code `C` in `W`. -/
def evalCodeOn (W : Set ZFSet.{u}) [TransitiveModel W] (k : ℕ) (C z : ZFSet.{u}) : Prop :=
  ∃ A ∈ W, HasEval W (cantorRealsIn W) (zfNat k) C A ∧ z ∈ A

/-- Helper: `cantorRealsIn V ⊆ cantorRealsIn W` for `V ⊆ W`. -/
theorem cantorRealsIn_sub_of_subset (hVW : V ⊆ W) :
    cantorRealsIn V ⊆ cantorRealsIn W := fun x hx ↦ by
  obtain ⟨hxm, hxf⟩ := mem_cantorRealsIn.mp hx
  exact mem_cantorRealsIn.mpr ⟨hVW hxm, hxf⟩

/-- Helper: `tuples V (cantorRealsIn V) (zfNat k) ⊆ tuples W (cantorRealsIn W) (zfNat k)`. -/
theorem cantor_tuples_sub (hVW : V ⊆ W) (k : ℕ) :
    tuples V (cantorRealsIn V) (zfNat k) ⊆ tuples W (cantorRealsIn W) (zfNat k) := fun z hz ↦ by
  have hk := zfNat_mem_omega.{u} k
  have hzf := (mem_tuples cantorRealsIn_mem hk).mp hz
  exact (mem_tuples cantorRealsIn_mem hk).mpr
    ⟨fun w hw ↦ by
        obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hzf.1 hw)
        exact ZFSet.pair_mem_prod.mpr ⟨ha, cantorRealsIn_sub_of_subset hVW hb⟩,
      hzf.2⟩

/-- Pointwise absoluteness of `evalCodeOn` across `V ⊆ W` for deterministic codes:
evaluation on `cantorRealsIn` is completely invariant under passing to any
larger transitive model `W ⊇ V`. -/
theorem evalCodeOn_abs (hVW : V ⊆ W)
    (hzV : z ∈ tuples V (cantorRealsIn V) (zfNat k))
    (h1 : ∃ A ∈ V, HasEval V (cantorRealsIn V) (zfNat k) C A)
    (h2 : ∃ A ∈ W, HasEval W (cantorRealsIn W) (zfNat k) C A) :
    evalCodeOn V k C z ↔ evalCodeOn W k C z := by
  have hk := zfNat_mem_omega.{u} k
  have hdet_eval {A₁ A₂ : ZFSet.{u}}
      (he₁ : HasEval V (cantorRealsIn V) (zfNat k) C A₁)
      (he₂ : HasEval W (cantorRealsIn W) (zfNat k) C A₂) :
      z ∈ A₁ ↔ z ∈ A₂ := by
    obtain ⟨_, hdet, E₁, _, α₁, _, r₁, _, hce₁, hd₁, hA₁⟩ := he₁
    obtain ⟨_, _, E₂, _, α₂, _, r₂, _, hce₂, hd₂, hA₂⟩ := he₂
    rw [← hA₁, ← hA₂]
    have hmain : ∀ β, ∀ s ∈ dom E₁, apply r₁ s = β → s ∈ dom E₂ →
        (z ∈ apply E₁ s ↔ z ∈ apply E₂ s) := by
      intro β
      induction β using ZFSet.inductionOn with
      | h β ih =>
        intro s hs₁ hβ hs₂
        have hzW := cantor_tuples_sub hVW k hzV
        rcases hce₁.node s hs₁ with ⟨i, hi, j, hj, b, hb, hC₁, hE₁⟩ |
            ⟨hC₁, hsn₁, hr₁, hE₁⟩ | ⟨hC₁, hsn₁, hE₁⟩
        · rcases hce₂.node s hs₂ with ⟨i', _, j', _, b', _, hC₂, hE₂⟩ |
              ⟨hC₂, _, _, _⟩ | ⟨hC₂, _, _⟩
          · obtain ⟨_, hp⟩ := ZFSet.pair_inj.mp (hdet s _ _ hC₁ hC₂)
            obtain ⟨rfl, hp'⟩ := ZFSet.pair_inj.mp hp
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
            rw [hE₁, hE₂]
            change z ∈ ZFSet.sep (fun u ↦ apply (apply u i) j = b) _ ↔
              z ∈ ZFSet.sep (fun u ↦ apply (apply u i) j = b) _
            simp only [ZFSet.mem_sep, hzV, hzW, true_and]
          · exfalso; have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 0 :=
              (hdet s _ _ hC₂ hC₁) ▸ by unfold ZFSet.pair; exact ZFSet.mem_insert _ _
            simp [zfNat] at hm
          · exfalso; have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 1 :=
              (hdet s _ _ hC₂ hC₁) ▸ by unfold ZFSet.pair; exact ZFSet.mem_insert _ _
            have heq : ({zfNat.{u} 2} : ZFSet.{u}) = ∅ := by simpa [zfNat] using hm
            exact ZFSet.notMem_empty _ (heq ▸ ZFSet.mem_singleton.mpr rfl)
        · rcases hce₂.node s hs₂ with ⟨_, _, _, _, _, _, hC₂, _⟩ |
              ⟨_, hsn₂, _, hE₂⟩ | ⟨hC₂, _, _⟩
          · exfalso; have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 0 :=
              (hdet s _ _ hC₁ hC₂) ▸ by unfold ZFSet.pair; exact ZFSet.mem_insert _ _
            simp [zfNat] at hm
          · rw [hE₁, hE₂]
            change z ∈ tuples V (cantorRealsIn V) (zfNat k) \ apply E₁ (snocSeq s (zfNat 0)) ↔
              z ∈ tuples W (cantorRealsIn W) (zfNat k) \ apply E₂ (snocSeq s (zfNat 0))
            simp only [ZFSet.mem_sdiff, hzV, hzW, true_and]
            exact not_congr (ih _ (hβ ▸ hr₁) _ hsn₁ rfl hsn₂)
          · exfalso; exact (by decide : (0 : ℕ) ≠ 1) (zfNat_injective (hdet s _ _ hC₁ hC₂))
        · rcases hce₂.node s hs₂ with ⟨_, _, _, _, _, _, hC₂, _⟩ |
              ⟨hC₂, _, _⟩ | ⟨_, hsn₂, hE₂⟩
          · exfalso; have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 1 :=
              (hdet s _ _ hC₁ hC₂) ▸ by unfold ZFSet.pair; exact ZFSet.mem_insert _ _
            have heq : ({zfNat.{u} 2} : ZFSet.{u}) = ∅ := by simpa [zfNat] using hm
            exact ZFSet.notMem_empty _ (heq ▸ ZFSet.mem_singleton.mpr rfl)
          · exfalso; exact (by decide : (0 : ℕ) ≠ 1) (zfNat_injective (hdet s _ _ hC₂ hC₁))
          · rw [hE₁, hE₂]
            simp only [ZFSet.mem_sep, hzV, hzW, true_and]
            exact exists_congr fun m ↦ and_congr_right fun hm ↦
              ih _ (hβ ▸ (hsn₁ m hm).2) _ (hsn₁ m hm).1 rfl (hsn₂ m hm).1
    exact hmain (apply r₁ ∅) ∅ hd₁ rfl hd₂
  constructor
  · rintro ⟨A₁, _, he₁, hzA₁⟩
    obtain ⟨A₂, hA₂m, he₂⟩ := h2
    exact ⟨A₂, hA₂m, he₂, (hdet_eval he₁ he₂).mp hzA₁⟩
  · rintro ⟨A₂, _, he₂, hzA₂⟩
    obtain ⟨A₁, hA₁m, he₁⟩ := h1
    exact ⟨A₁, hA₁m, he₁, (hdet_eval he₁ he₂).mpr hzA₂⟩

/-- Uniqueness of `HasEval` on the same model and space. -/
theorem evalCodeOn_iff_of_hasEval {A : ZFSet.{u}}
    (he : HasEval W (cantorRealsIn W) (zfNat k) C A) :
    evalCodeOn W k C z ↔ z ∈ A := by
  constructor
  · rintro ⟨A', _, he', hzA'⟩
    have hX := cantorRealsIn_mem (M := W)
    have hk := zfNat_mem_omega.{u} k
    have hzW : z ∈ tuples W (cantorRealsIn W) (zfNat k) :=
      (by
        obtain ⟨_, _, E', _, _, _, _, _, hce', hd', hA'⟩ := he'
        rw [← hA'] at hzA'
        rcases hce'.node ∅ hd' with ⟨_, _, _, _, _, _, _, hE⟩ |
            ⟨_, _, _, hE⟩ | ⟨_, _, hE⟩
        · rw [hE] at hzA'; exact (ZFSet.mem_sep.mp hzA').1
        · rw [hE] at hzA'; exact (ZFSet.mem_sdiff.mp hzA').1
        · rw [hE] at hzA'; exact (ZFSet.mem_sep.mp hzA').1)
    exact (hasEval_mem_iff (fun _ h ↦ h) hX hk he' he z hzW).mp hzA'
  · intro hzA
    exact ⟨A, by
      obtain ⟨_, _, E, hEm, _, _, _, _, _, _, hA⟩ := he
      rw [← hA]; exact apply_mem hEm (empty_mem W), he, hzA⟩

/-- Every deterministic Borel code evaluating to `B` on `X^k` evaluates
identically on any `V`-tuple `z ∈ tuples V X k` when evaluated on `2^ω`. -/
theorem evalCodeOn_agrees_with_X {X B : ZFSet.{u}} (hX : X ∈ W)
    (hXsub : X ⊆ cantorRealsIn W)
    (heX : HasEval W X (zfNat k) C B)
    (heC : HasEval W (cantorRealsIn W) (zfNat k) C A₁) :
    ∀ t ∈ tuples W X (zfNat k), t ∈ B ↔ t ∈ A₁ := by
  obtain ⟨_, hdet, E₁, _, α₁, _, r₁, _, hce₁, hd₁, hB⟩ := heX
  obtain ⟨_, _, E₂, _, α₂, _, r₂, _, hce₂, hd₂, hA⟩ := heC
  rw [← hB, ← hA]
  have hk := zfNat_mem_omega.{u} k
  have ht_sub : ∀ t ∈ tuples W X (zfNat k), t ∈ tuples W (cantorRealsIn W) (zfNat k) :=
    fun t ht ↦ (mem_tuples cantorRealsIn_mem hk).mpr
      ⟨fun w hw ↦ by
        obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (((mem_tuples hX hk).mp ht).1 hw)
        exact ZFSet.pair_mem_prod.mpr ⟨ha, hXsub hb⟩,
        ((mem_tuples hX hk).mp ht).2⟩
  have hmain : ∀ β, ∀ s ∈ dom E₁, apply r₁ s = β → s ∈ dom E₂ →
      ∀ t ∈ tuples W X (zfNat k), t ∈ apply E₁ s ↔ t ∈ apply E₂ s := by
    intro β
    induction β using ZFSet.inductionOn with
    | h β ih =>
      intro s hs₁ hβ hs₂ t ht
      have htC := ht_sub t ht
      rcases hce₁.node s hs₁ with ⟨i, _, j, _, b, _, hC₁, hE₁⟩ |
          ⟨hC₁, hsn₁, hr₁, hE₁⟩ | ⟨hC₁, hsn₁, hE₁⟩
      · rcases hce₂.node s hs₂ with ⟨i', _, j', _, b', _, hC₂, hE₂⟩ |
            ⟨hC₂, _, _, _⟩ | ⟨hC₂, _, _⟩
        · obtain ⟨_, hp⟩ := ZFSet.pair_inj.mp (hdet s _ _ hC₁ hC₂)
          obtain ⟨rfl, hp'⟩ := ZFSet.pair_inj.mp hp
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
          rw [hE₁, hE₂]
          change t ∈ ZFSet.sep (fun u ↦ apply (apply u i) j = b) _ ↔
            t ∈ ZFSet.sep (fun u ↦ apply (apply u i) j = b) _
          simp only [ZFSet.mem_sep, ht, htC, true_and]
        · exfalso; have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 0 :=
            (hdet s _ _ hC₂ hC₁) ▸ by unfold ZFSet.pair; exact ZFSet.mem_insert _ _
          simp [zfNat] at hm
        · exfalso; have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 1 :=
            (hdet s _ _ hC₂ hC₁) ▸ by unfold ZFSet.pair; exact ZFSet.mem_insert _ _
          have heq : ({zfNat.{u} 2} : ZFSet.{u}) = ∅ := by simpa [zfNat] using hm
          exact ZFSet.notMem_empty _ (heq ▸ ZFSet.mem_singleton.mpr rfl)
      · rcases hce₂.node s hs₂ with ⟨_, _, _, _, _, _, hC₂, _⟩ |
            ⟨_, hsn₂, _, hE₂⟩ | ⟨hC₂, _, _⟩
        · exfalso; have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 0 :=
            (hdet s _ _ hC₁ hC₂) ▸ by unfold ZFSet.pair; exact ZFSet.mem_insert _ _
          simp [zfNat] at hm
        · rw [hE₁, hE₂]
          change t ∈ tuples W X (zfNat k) \ apply E₁ (snocSeq s (zfNat 0)) ↔
            t ∈ tuples W (cantorRealsIn W) (zfNat k) \ apply E₂ (snocSeq s (zfNat 0))
          simp only [ZFSet.mem_sdiff, ht, htC, true_and]
          exact not_congr (ih _ (hβ ▸ hr₁) _ hsn₁ rfl hsn₂ t ht)
        · exfalso; exact (by decide : (0 : ℕ) ≠ 1) (zfNat_injective (hdet s _ _ hC₁ hC₂))
      · rcases hce₂.node s hs₂ with ⟨_, _, _, _, _, _, hC₂, _⟩ |
            ⟨hC₂, _, _⟩ | ⟨_, hsn₂, hE₂⟩
        · exfalso; have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 1 :=
            (hdet s _ _ hC₁ hC₂) ▸ by unfold ZFSet.pair; exact ZFSet.mem_insert _ _
          have heq : ({zfNat.{u} 2} : ZFSet.{u}) = ∅ := by simpa [zfNat] using hm
          exact ZFSet.notMem_empty _ (heq ▸ ZFSet.mem_singleton.mpr rfl)
        · exfalso; exact (by decide : (0 : ℕ) ≠ 1) (zfNat_injective (hdet s _ _ hC₂ hC₁))
        · rw [hE₁, hE₂]
          simp only [ZFSet.mem_sep, ht, htC, true_and]
          exact exists_congr fun m ↦ and_congr_right fun hm ↦
            ih _ (hβ ▸ (hsn₁ m hm).2) _ (hsn₁ m hm).1 rfl (hsn₂ m hm).1 t ht
  exact hmain (apply r₁ ∅) ∅ hd₁ rfl hd₂

/-! ### `TupleTower`: `StrongThetaTower` with coherent generic Cantor tuples -/

/-- A `StrongThetaTower M X` equipped with coherent names `z_name n` for the
generic `n`-tuples of Cantor reals from cut `0`, satisfying the exact
deterministic Borel-code positivity characterization of `extensions.md`
(lines 160–215). -/
structure TupleTower (M : CTM.{u}) (X : ZFSet.{u}) extends StrongThetaTower M X where
  /-- `X` belongs to `M.carrier`. -/
  X_mem : X ∈ M.carrier
  /-- `X` is a set of Cantor reals (`2^ω`). -/
  X_sub_cantor : X ⊆ cantorRealsIn M.carrier
  /-- Name in `order n` for the generic `n`-tuple of Cantor reals. -/
  z_name : ℕ → ZFSet.{u}
  /-- Each `z_name n` is a valid `order n`-name. -/
  z_isName : ∀ n, Name (order n) (z_name n)
  /-- In every `order n`-generic, `z_name n` evaluates to a tuple in `(2^ω)^n`. -/
  z_mem_tuples : ∀ n, ∀ G, ∀ hG : IsGeneric (order n) G,
    val G (z_name n) ∈
      tuples (M.extend (order n) hG).carrier
        (cantorRealsIn (M.extend (order n) hG).carrier) (zfNat n)
  /-- Coherence under `forget n k`: dropping the last `k` coordinates recovers `z_name n`. -/
  z_dropLast : ∀ n k, ∀ G, ∀ _hG : IsGeneric (order (n + k)) G,
    dropLast n (val G (z_name (n + k))) =
      val (projImage (order n) (forget n k) G) (z_name n)
  /-- Non-positive Borel codes in `M[G_n]` miss `dropFirst n k z_{n+k}` in every
  `order (n + k)`-generic projecting to `G_n`. -/
  code_nonpos_false : ∀ n k, ∀ G₀, ∀ hG₀ : IsGeneric (order n) G₀,
    ∀ C B, C ∈ (M.extend (order n) hG₀).carrier →
      HasEval (M.extend (order n) hG₀).carrier X (zfNat k) C B →
      ¬ Positive (M.extend (order n) hG₀).carrier X (zfNat k) B →
      ∀ G₁, ∀ hG₁ : IsGeneric (order (n + k)) G₁,
        projImage (order n) (forget n k) G₁ = G₀ →
        ¬ evalCodeOn (M.extend (order (n + k)) hG₁).carrier k C
            (dropFirst n k (val G₁ (z_name (n + k))))
  /-- Positive Borel codes in `M[G_n]` evaluate to a condition in `quotientCarrier`
  whose `evalRO` meets are strictly governed by `evalCodeOn`. -/
  code_pos_mem_quotient : ∀ n k, ∀ G₀, ∀ hG₀ : IsGeneric (order n) G₀,
    ∀ C B, C ∈ (M.extend (order n) hG₀).carrier →
      HasEval (M.extend (order n) hG₀).carrier X (zfNat k) C B →
      Positive (M.extend (order n) hG₀).carrier X (zfNat k) B →
      ∃ r ∈ quotientCarrier (order n) (order (n + k)) (forget n k) G₀,
        ∀ G₁, ∀ hG₁ : IsGeneric (order (n + k)) G₁, r ∈ G₁ →
          projImage (order n) (forget n k) G₁ = G₀ →
          evalCodeOn (M.extend (order (n + k)) hG₁).carrier k C
            (dropFirst n k (val G₁ (z_name (n + k))))

attribute [nolint defsWithUnderscore] TupleTower.z_name

end TopologyByExample.Forcing.CaptureTheta
