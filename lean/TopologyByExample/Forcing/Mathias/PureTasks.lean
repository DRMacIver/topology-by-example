/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Mathias.Decide
public import TopologyByExample.Forcing.Submodels.CountableModel
import TopologyByExample.Forcing.Model.ChoiceRecursion

/-!
# Meeting requirements by pure extensions in Mathias forcing

If a dense property passes from all immediate successors to some pure
extension of the parent, it holds at a pure extension of every condition.
We apply pure decision to the assertion that the property can be obtained
below every shrinking of the reservoir.

Countably many requirements attainable by pure extensions inside an
elementary submodel can be made dense below one condition. At each stem
we meet as many requirements as the length of the stem.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Mathias

open TransitiveModel PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {s A X θ K : ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → Prop}

/-- Open requirements on the immediate successors alone can be fused. -/
theorem fusion_children (h : Cond V s A) (hR : Definable2 V R)
    (hm : ∀ {t X Y}, Cond V t X → Cond V t Y → Y ⊆ X → R t X → R t Y)
    (hd : ∀ k ∈ A, ∀ X, Cond V (snoc s k) X → X ⊆ A →
      ∃ Y, Cond V (snoc s k) Y ∧ Y ⊆ X ∧ R (snoc s k) Y) :
    ∃ B, Cond V s B ∧ B ⊆ A ∧ ∀ k ∈ B, R (snoc s k) (tail (snoc s k) B) := by
  have hs := trans (finSeqs_mem_of_mem (omega_mem (M := V))) h.seq
  have hsn : Definable2 V fun k u ↦ u = snoc s k :=
    ((PureDelta0.isSnoc 2 0 1).toDefinable2 (M := V) [s] (by simpa using hs)).of_iff
      fun _ _ ↦ Iff.rfl
  have hA := h.mem
  obtain ⟨B, hB, hBA, hf⟩ := fusion h
    (R := fun u Z ↦ ∀ k ∈ A, u = snoc s k → R u Z) (by zfdef [hsn, hR])
    (fun _ _ _ _ hX hY _ hYX hr k hk he ↦ hm hX hY hYX (hr k hk he))
    fun u X _ hX hXA ↦ by
      by_cases he : ∃ k ∈ A, u = snoc s k
      · obtain ⟨k, hk, rfl⟩ := he
        obtain ⟨Y, hY, hYX, hr⟩ := hd k hk X hX hXA
        exact ⟨Y, hY, hYX, fun _ _ _ ↦ hr⟩
      · exact ⟨X, hX, fun _ h ↦ h, fun k hk h ↦ (he ⟨k, hk, h⟩).elim⟩
  exact ⟨B, hB, hBA, fun k hk ↦ hf _ (.step .base hk (hB.above k hk)) k (hBA hk) rfl⟩

/-- A dense property inherited by shrinking the reservoir can be achieved by a
pure extension if the property on all immediate successors suffices for this. -/
theorem exists_pure_of_children (h : Cond V s A) (hR : Definable2 V R)
    (hm : ∀ {t X Y}, R t X → Y ⊆ X → R t Y)
    (hd : ∀ {t X}, Cond V t X → ∃ u Y, Node t X u ∧ Cond V u Y ∧ Y ⊆ X ∧ R u Y)
    (hj : ∀ {t X}, Cond V t X → (∀ k ∈ X, R (snoc t k) (tail (snoc t k) X)) →
      ∃ Y ∈ parts V ZFSet.omega, Y ⊆ X ∧ R t Y) :
    ∃ B ∈ parts V ZFSet.omega, B ⊆ A ∧ R s B := by
  have hI := parts_mem (N := V) (omega_mem (M := V))
  let Star (t X : ZFSet.{u}) : Prop := ∀ Y ∈ parts V ZFSet.omega, Y ⊆ X →
    ∃ Z ∈ parts V ZFSet.omega, Z ⊆ Y ∧ R t Z
  obtain ⟨B, hB, hBA, hdec⟩ := pure_decision h (R := Star) (by unfold Star; zfdef [hR])
    (fun _ _ _ _ _ _ _ hYX h Z hZ hZY ↦ h Z hZ fun _ h ↦ hYX (hZY h))
    fun t X _ hX _ hk Y hY hYX ↦ by
      obtain ⟨W, hW, hWY, hR⟩ := fusion_children (Cond.of_mem_parts hX hY hYX) hR
        (fun _ _ hYX hr ↦ hm hr hYX) fun k hkY Z hZ hZY ↦ by
          obtain ⟨Z', hZ', hZZ, hr⟩ := hk k (hYX hkY) Z (Cond.mem_parts hZ)
            (hZ.subset_tail fun _ h ↦ hYX (hZY h))
          exact ⟨Z', Cond.of_mem_parts hZ hZ' hZZ, hZZ, hr⟩
      obtain ⟨Z, hZ, hZW, hr⟩ := hj hW hR
      exact ⟨Z, hZ, fun _ h ↦ hWY (hZW h), hr⟩
  rcases hdec with hs | hno
  · obtain ⟨Z, hZ, hZB, hr⟩ := hs B (Cond.mem_parts hB) fun _ h ↦ h
    exact ⟨Z, hZ, fun _ h ↦ hBA (hZB h), hr⟩
  obtain ⟨u, Y, hu, hY, hYB, hr⟩ := hd hB
  exact (hno u Y hu hY hYB fun Z hZ hZY ↦ ⟨Z, hZ, fun _ h ↦ h, hm hr hZY⟩).elim

/-- A countable sequence of open requirements attainable at every stem by
shrinking in the model can be made dense below one pure extension. -/
theorem fusion_in_model (h : Cond V s A) (hK : Model V θ K) (hAK : A ∈ K)
    (hR : Definable2 V R)
    (hm : ∀ {j p q}, R j p → (mathiasPoset V).Le q p → R j q)
    (hd : ∀ j : ℕ, ∀ t X, Cond V t X → X ∈ K →
      ∃ Y ∈ K, Cond V t Y ∧ Y ⊆ X ∧ R (zfNat j) (code t Y)) :
    ∃ B, Cond V s B ∧ B ⊆ A ∧ ∀ j : ℕ, ∀ p, (mathiasPoset V).Le p (code s B) →
      ∃ q, (mathiasPoset V).Le q p ∧ R (zfNat j) q := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hF := finSeqs_mem_of_mem hw
  have hPF := powersetIn_mem hF
  have hco := definable_code3 (N := V)
  have hKV := hK.elem.1
  have hws := hK.countable_subset (hK.omega_mem hAK) isCountableIn_omega
  let S := ZFSet.sep (· ∈ K) (parts V A)
  have hSm {Y : ZFSet.{u}} : Y ∈ S ↔ Y ∈ parts V ZFSet.omega ∧ Y ⊆ A ∧ Y ∈ K := by
    rw [ZFSet.mem_sep, mem_parts h.mem, mem_nat_parts]
    tauto
  let Req (t Y : ZFSet.{u}) : Prop := ∀ j ∈ ZFSet.omega.{u}, (∃ v ∈ ZFSet.omega.{u},
    ZFSet.pair j v ∈ t) → ∃ q ∈ powersetIn V (finSeqs ZFSet.omega.{u}), q = code t Y ∧ R j q
  have hRi {t Y : ZFSet.{u}} (hY : Cond V t Y) : Req t Y ↔ ∀ j : ℕ, zfNat j ∈ dom t →
      R (zfNat j) (code t Y) := by
    constructor
    · intro hr j hj
      obtain ⟨v, hv⟩ := mem_dom.mp hj
      obtain ⟨_, _, rfl, h⟩ := hr _ (zfNat_mem_omega j)
        ⟨v, (ZFSet.pair_mem_prod.mp ((finSeqs_isFunc_dom hY.seq).1 hv)).2, hv⟩
      exact h
    · rintro hr j hj ⟨v, -, hv⟩
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      exact ⟨_, code_mem_powersetIn (trans hF hY.seq) hY.mem, rfl,
        hr j (mem_dom.mpr ⟨v, hv⟩)⟩
  obtain ⟨B, hB, hBA, hBR⟩ := fusion_in (S := S) (R := Req) h
    (sep_mem_of_definable (by zfdef) (parts_mem h.mem)) ZFSet.sep_subset
    (hSm.mpr ⟨Cond.mem_parts h, fun _ h ↦ h, hAK⟩) (fun Y hY n hn ↦ by
      obtain ⟨hY, hYA, hYK⟩ := hSm.mp hY
      let Z := ZFSet.sep (fun k ↦ n ∈ k) Y
      have hZ : Z ∈ K := hK.sep hYK (PureDelta0.mem 1 0) [n] (by simp [hws hn]) fun _ _ ↦ Iff.rfl
      obtain ⟨W, -, hWi, hWY, hWn⟩ := exists_beyond (mem_nat_parts.mp hY).1
        (mem_nat_parts.mp hY).2 hn
      refine ⟨Z, hSm.mpr ⟨mem_nat_parts.mpr ⟨hK.trans hZ, fun _ hk ↦
        (mem_nat_parts.mp hY).2.1 (ZFSet.sep_subset hk), fun i hi ↦ ?_⟩,
          fun _ hk ↦ hYA (ZFSet.sep_subset hk), hZ⟩, ZFSet.sep_subset,
            fun _ hk ↦ (ZFSet.mem_sep.mp hk).2⟩
      obtain ⟨k, hk, hik⟩ := hWi.2 i hi
      exact ⟨k, ZFSet.mem_sep.mpr ⟨hWY hk, hWn k hk⟩, hik⟩)
    (by unfold Req; zfdef [hR, hco])
    (fun _ _ _ _ hY hZ _ hZY hr ↦ (hRi hZ).mpr fun j hj ↦
      hm ((hRi hY).mp hr j hj) (hY.le_shrink hZ hZY))
    fun t X hX _ hc ↦ by
      obtain ⟨l, htl⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega hc.seq)
      obtain ⟨-, hXA, hXK⟩ := hSm.mp hX
      have key (i : ℕ) : ∃ Y ∈ K, Cond V t Y ∧ Y ⊆ X ∧ ∀ j < i, R (zfNat j) (code t Y) := by
        induction i with
        | zero => exact ⟨X, hXK, hc, fun _ h ↦ h, by simp⟩
        | succ i ih =>
          obtain ⟨Y, hYK, hY, hYX, hr⟩ := ih
          obtain ⟨Z, hZK, hZ, hZY, hri⟩ := hd i t Y hY hYK
          refine ⟨Z, hZK, hZ, fun _ h ↦ hYX (hZY h), fun j hj ↦ ?_⟩
          rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hj | rfl
          · exact hm (hr j hj) (hY.le_shrink hZ hZY)
          · exact hri
      obtain ⟨Y, hYK, hY, hYX, hr⟩ := key l
      exact ⟨Y, hSm.mpr ⟨Cond.mem_parts hY, fun _ h ↦ hXA (hYX h), hYK⟩,
        hYX, (hRi hY).mpr fun j hj ↦ hr j (zfNat_mem_iff.mp (htl ▸ hj))⟩
  refine ⟨B, hB, hBA, fun j p hp ↦ ?_⟩
  obtain ⟨t, X, hX, rfl, ht, hXB⟩ := cond_of_le hB hp
  obtain ⟨v, hv, hjv⟩ := exists_long hX j
  have hvB := ht.trans hv hXB
  have hcv := hX.node hv
  have hcB := hB.node hvB
  exact ⟨_, code_le_code hX hcv hv (tail_subset _ _),
    hm ((hRi hcB).mp (hBR v hvB) j hjv) (hcB.le_shrink hcv (tail_mono hXB))⟩

/-- **Convergence.** Suppose that arbitrarily large members `k` of `X` have the properties `G n`,
which become stronger with `n`. Then almost all members of some infinite subset have each of these
properties. -/
theorem exists_diagonal (hX : X ∈ parts V ZFSet.omega) {G : ZFSet.{u} → ZFSet.{u} → Prop}
    (hG : Definable2 V G) (hGm : ∀ i j : ℕ, i ≤ j → ∀ k, G (zfNat j) k → G (zfNat i) k)
    (hi : ∀ n : ℕ, ∀ i ∈ ZFSet.omega.{u}, ∃ k ∈ X, i ∈ k ∧ G (zfNat n) k) :
    ∃ Y ∈ parts V ZFSet.omega, Y ⊆ X ∧
      ∀ n : ℕ, ∃ i ∈ ZFSet.omega.{u}, ∀ k ∈ Y, i ∈ k → G (zfNat n) k := by
  obtain ⟨hXV, hXi⟩ := mem_nat_parts.mp hX
  obtain ⟨a₀, ha₀⟩ := nonempty_of_inf hXi
  obtain ⟨f, hf, -, hstep⟩ := exists_omega_chain_of_step hXV ha₀
    (Step := fun n k l ↦ k ∈ l ∧ G n l) (by zfdef [hG]) fun n hn k hk ↦ by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨l, hl, hkl, h⟩ := hi n k (hXi.1 hk)
      exact ⟨l, hl, hkl, h⟩
  obtain ⟨hfV, hff⟩ := (mem_funsIn omega_mem hXV).mp hf
  have hap (n : ℕ) : apply f (zfNat n) ∈ X := apply_mem_codomain hff (zfNat_mem_omega n)
  choose α hα using fun n : ℕ ↦ mem_omega_iff.mp (hXi.1 (hap n))
  have hmono : StrictMono α := strictMono_nat_of_lt_succ fun n ↦ by
    have := (hstep n).1
    rwa [hα, hα, zfNat_mem_iff] at this
  have hmem {k : ZFSet.{u}} : k ∈ ran f ↔ ∃ n : ℕ, k = zfNat (α n) := by
    refine mem_ran.trans ⟨fun ⟨i, hi⟩ ↦ ?_, fun ⟨n, hn⟩ ↦ ⟨zfNat n, ?_⟩⟩
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hff.1 hi)).1
      exact ⟨n, (apply_eq_of_mem (isFunction_of_isFunc hff) hi).symm.trans (hα n)⟩
    · rw [hn, ← hα]
      exact pair_apply_mem (isFunction_of_isFunc hff)
        ((dom_eq_of_isFunc hff).symm ▸ zfNat_mem_omega n)
  have hs : ran f ⊆ X := fun k hk ↦ by
    obtain ⟨n, rfl⟩ := hmem.mp hk
    exact hα n ▸ hap n
  refine ⟨ran f, mem_nat_parts.mpr ⟨ran_mem hfV, fun _ h ↦ hXi.1 (hs h), fun n hn ↦ ?_⟩, hs,
    fun n ↦ ⟨zfNat (α n), zfNat_mem_omega _, fun k hk hnk ↦ ?_⟩⟩
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨_, hmem.mpr ⟨n + 1, rfl⟩, zfNat_mem_iff.mpr (hmono.le_apply (x := n + 1))⟩
  · obtain ⟨j, rfl⟩ := hmem.mp hk
    have hnj := hmono.lt_iff_lt.mp (zfNat_mem_iff.mp hnk)
    obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_lt hnj
    have := (hstep (n + j)).2
    rw [hα] at this
    exact hGm n (n + j) (Nat.le_add_right _ _) _ this

end TopologyByExample.Forcing.Mathias
