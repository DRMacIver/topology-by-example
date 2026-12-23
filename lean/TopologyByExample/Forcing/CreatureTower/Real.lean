/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureTower.Decide
public import TopologyByExample.Forcing.Mathias.Real

/-!
# The generic real of Mathias forcing relative to a selective coideal

The union of the stems of the conditions in a generic filter is an increasing function. It
dominates every function of the ground model, and its range is almost contained in or almost
disjoint from every set of natural numbers of the ground model. The range is almost contained in
each set which meets all members of the coideal in members of the coideal.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.CreatureTower

open TransitiveModel Mathias

section Filter

variable {N : Set ZFSet.{u}} [TransitiveModel N] {G : Set ZFSet.{u}}
  {H s t v A B X Y Z n k p q g : ZFSet.{u}} {hH : Coideal N H}

/-- Codes in the filter are codes of conditions relative to the coideal. -/
theorem hCond_of_mem (hG : IsGeneric (towerPoset hH) G) (h : Cond N s A) (hs : code s A ∈ G) :
    HCond N H s A := by
  obtain ⟨t, B, h', he⟩ := (mem_towerP hH).mp (hG.subset hs)
  obtain ⟨rfl, rfl⟩ := h.code_inj h'.toCond he
  exact h'

/-- The filter contains conditions with arbitrarily long stems. -/
theorem exists_long_mem (hG : IsGeneric (towerPoset hH) G) (hn : n ∈ ZFSet.omega) :
    ∃ s A, HCond N H s A ∧ code s A ∈ G ∧ n ∈ dom s := by
  have hF : finSeqs ZFSet.omega.{u} ∈ N := finSeqs_mem_of_mem omega_mem
  have hHN := hH.mem
  have hnN := trans omega_mem hn (M := N)
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨q, hq, ⟨s, hs, A, hA, rfl, hns⟩, -⟩ := hG.meets_definable_denseBelow hG.one_mem
    (Q := fun q ↦ ∃ s ∈ finSeqs ZFSet.omega, ∃ A ∈ H, q = code s A ∧ zfNat m ∈ dom s)
    (by zfdef [dt_code (N := N) (.var 1) (.var 0)]) fun q hq _ ↦ by
      obtain ⟨s, A, h, rfl⟩ := (mem_towerP hH).mp hq
      obtain ⟨t, ht, hmt⟩ := exists_long h.toCond m
      have hc := h.node hH ht
      exact ⟨_, hc.mem_P hH, h.le hH hc ht (tail_subset _ _), t, hc.seq, _, hc.part, rfl, hmt⟩
  obtain ⟨s', A', h, he⟩ := (mem_towerP hH).mp (hG.subset hq)
  obtain ⟨k, hk⟩ := nonempty_of_inf h.inf
  obtain ⟨l, hl, hkl⟩ := (mem_code hs (hH.inf A hA).1).mp
    (he ▸ (snoc_mem_code h.seq h.inf.1 (h.inf.1 hk)).mpr hk)
  obtain rfl := snoc_stem_inj h.seq hs (h.inf.1 hk) ((hH.inf A hA).1 hl) hkl
  exact ⟨_, A', h, he ▸ hq, hns⟩

/-- Two conditions of the filter have a common extension in it. -/
theorem exists_common_mem (hG : IsGeneric (towerPoset hH) G) (h : HCond N H s A)
    (hs : code s A ∈ G) (h' : HCond N H t B) (ht : code t B ∈ G) :
    ∃ v X, HCond N H v X ∧ code v X ∈ G ∧ Node s A v ∧ X ⊆ A ∧ Node t B v ∧ X ⊆ B := by
  obtain ⟨r, hr, h1, h2⟩ := hG.directed hs ht
  obtain ⟨v, X, hX, rfl, hn, hXA⟩ := h.of_le hH h1
  obtain ⟨t', X', hX', he, h3, h4⟩ := h'.of_le hH h2
  obtain ⟨rfl, rfl⟩ := hX.toCond.code_inj hX'.toCond he
  exact ⟨v, X, hX, hr, hn, hXA, h3, h4⟩

/-- The generic real is a function on the natural numbers. -/
theorem isFunc_real (hG : IsGeneric (towerPoset hH) G) :
    ZFSet.IsFunc ZFSet.omega ZFSet.omega (real N G) := by
  refine ⟨ZFSet.sep_subset, fun n hn ↦ ?_⟩
  obtain ⟨s, A, h, hs, hns⟩ := exists_long_mem hG hn
  obtain ⟨k, hk⟩ := mem_dom.mp hns
  refine ⟨k, mem_real.mpr ⟨s, A, h.toCond, hs, hk⟩, fun l hl ↦ ?_⟩
  obtain ⟨t, B, h', ht, hl⟩ := mem_real.mp hl
  replace h' := hCond_of_mem hG h' ht
  obtain ⟨v, X, hX, -, h1, -, h2, -⟩ := exists_common_mem hG h hs h' ht
  exact (finSeqs_isFunction hX.seq).2 _ _ _ (h2.subset hl) (h1.subset hk)

/-- The part of the generic real beyond the stem of a condition of the filter. -/
theorem exists_branch (hG : IsGeneric (towerPoset hH) G) (h : HCond N H s B)
    (hs : code s B ∈ G) (hn : n ∈ ZFSet.omega) (hns : n ∉ dom s) :
    ∃ t k, Node s B t ∧ k ∈ B ∧ Above t k ∧ dom t = n ∧ apply (real N G) n = k ∧
      code (snoc t k) (tail (snoc t k) B) ∈ G := by
  obtain ⟨u, C, h', hu, hnu⟩ := exists_long_mem hG hn
  obtain ⟨v, X, hX, hv, h1, hXB, h2, -⟩ := exists_common_mem hG h hs h' hu
  obtain ⟨t, k, h3, hk, hak, hd, h4⟩ := h1.split h.seq h.inf.1
    (finSeqs_subset_dom_of_subset h2.subset hnu) hns
  have hc := h.node hH (.step h3 hk hak)
  refine ⟨t, k, h3, hk, hak, hd, apply_eq_of_mem (isFunction_of_isFunc (isFunc_real hG))
    (mem_real.mpr ⟨v, X, hX.toCond, hv, h4.subset (mem_snoc.mpr (.inl (by rw [hd])))⟩),
    hG.upward hv (hc.mem_P hH) (hc.le hH hX
      (h4.of_subset hc.seq h.inf.1 .base h4.subset) fun l hl ↦ ?_)⟩
  exact mem_tail.mpr ⟨hXB hl, h4.above (hX.above l hl)⟩

/-- A fusion gives a condition of the filter. -/
theorem generic_fusion (hG : IsGeneric (towerPoset hH) G) {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hR : Definable2 N R)
    (hs : ∀ t X Y, HCond N H t X → HCond N H t Y → Y ⊆ X → R t X → R t Y)
    (hd : ∀ t X, HCond N H t X → ∃ Y, HCond N H t Y ∧ Y ⊆ X ∧ R t Y) :
    ∃ s B, HCond N H s B ∧ code s B ∈ G ∧ ∀ t, Node s B t → R t (tail t B) := by
  have hF : finSeqs ZFSet.omega.{u} ∈ N := finSeqs_mem_of_mem omega_mem
  have hHN := hH.mem
  have hf : Definable3 N Flat := (delta0_flat 0 1 2).toDefinablePred
  have hR' : Definable2 N (fun t B ↦ R t (tail t B)) := hR.app (.var 0) (dt_tail (.var 0) (.var 1))
  have hi : Definable1 N (fun s ↦ Node ∅ ZFSet.omega s ∨ s ∉ finSeqs ZFSet.omega) := by
    refine ((delta0_increasing 0).toDefinablePred.or
      (DefinablePred.mem' (.var 0) (.const hF)).not).of_iff fun ρ _ ↦ ?_
    by_cases h : ρ 0 ∈ finSeqs ZFSet.omega
    · exact or_congr_left (increasing_iff h).symm
    · exact iff_of_true (.inr h) (.inr h)
  obtain ⟨q, hq, ⟨s, hsF, B, hB, rfl, hall⟩, -⟩ := hG.meets_definable_denseBelow hG.one_mem
    (Q := fun q ↦ ∃ s ∈ finSeqs ZFSet.omega, ∃ B ∈ H, q = code s B ∧
      ∀ t ∈ finSeqs ZFSet.omega, Flat s q t → R t (tail t B))
    (by zfdef [hf, hR', dt_code (N := N) (.var 1) (.var 0)]) fun q hq _ ↦ by
      obtain ⟨s, A, h, rfl⟩ := (mem_towerP hH).mp hq
      obtain ⟨B, hB, hBA, hall⟩ := hFusion hH h hR
        (fun t X Y _ hX hY _ hYX ↦ hs t X Y hX hY hYX) fun t X _ hX _ ↦ hd t X hX
      exact ⟨_, hB.mem_P hH, h.le_shrink hH hB hBA, s, h.seq, B, hB.part, rfl,
        fun t ht hf ↦ hall t ((node_iff h.seq hB.inf.1 ht).mpr hf)⟩
  have hBo := (hH.inf B hB).1
  obtain ⟨s', B', h, he⟩ := (mem_towerP hH).mp (hG.subset hq)
  obtain ⟨k, hk⟩ := nonempty_of_inf h.inf
  obtain ⟨l, hl, hkl⟩ := (mem_code hsF hBo).mp
    (he ▸ (snoc_mem_code h.seq h.inf.1 (h.inf.1 hk)).mpr hk)
  obtain rfl := snoc_stem_inj h.seq hsF (h.inf.1 hk) (hBo hl) hkl
  obtain rfl : B' = B := ZFSet.ext fun k ↦
    ⟨fun hk ↦ (snoc_mem_code hsF hBo (h.inf.1 hk)).mp
      (he ▸ (snoc_mem_code hsF h.inf.1 (h.inf.1 hk)).mpr hk),
      fun hk ↦ (snoc_mem_code hsF h.inf.1 (hBo hk)).mp
        (he ▸ (snoc_mem_code hsF hBo (hBo hk)).mpr hk)⟩
  refine ⟨_, _, h, hq, fun t ht ↦ ?_⟩
  have hts := ht.seq hsF hBo
  exact hall t hts ((node_iff hsF hBo hts).mp ht)

/-- The generic real eventually dominates every function of the ground model. -/
theorem real_dominates (hG : IsGeneric (towerPoset hH) G) (hg : g ∈ omegaFunsIn N) :
    ∃ m ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, m ⊆ n → apply g n ∈ apply (real N G) n := by
  obtain ⟨hgN, hgf⟩ := mem_omegaFunsIn.mp hg
  have hgi := isFunction_of_isFunc hgf
  obtain ⟨s, B, h, hs, hall⟩ := generic_fusion hG
    (R := fun t X ↦ ∀ k ∈ X, ∀ a ∈ dom g, ∀ b ∈ ran g, ZFSet.pair a b ∈ g → dom t = a → b ∈ k)
    ((((PureDelta0.ball 2 (PureDelta0.ball_dom 1 (PureDelta0.ball_ran 2
      ((PureDelta0.pair_mem 1 0 3).imp ((((PureDelta0.ball_dom 4 (PureDelta0.mem 0 2)).and
        (PureDelta0.ball 1 (PureDelta0.mem_dom 0 5)))).imp
          (PureDelta0.mem 0 2)))))).toDefinablePred.spec hgN)).of_iff fun _ _ ↦ by
            simp only [envCons_zero, envCons_succ]
            refine forall₂_congr fun k _ ↦ forall₂_congr fun a _ ↦ forall₂_congr fun b _ ↦
              imp_congr_right fun _ ↦ imp_congr_left
                ⟨fun h ↦ ZFSet.ext fun x ↦ ⟨h.1 x, h.2 x⟩,
                  fun h ↦ h ▸ ⟨fun _ h ↦ h, fun _ h ↦ h⟩⟩)
    (fun t X Y _ _ hYX h k hk ↦ h k (hYX hk)) fun t X hX ↦ by
      have hm := apply_mem_codomain hgf (finSeqs_dom_mem_omega hX.seq)
      refine ⟨_, hX.shrink hH (hH.beyond_mem hX.part hm) beyond_subset, beyond_subset,
        fun k hk a _ b _ hab hd ↦ ?_⟩
      subst hd
      exact apply_eq_of_mem hgi hab ▸ (mem_beyond.mp hk).2
  refine ⟨dom s, finSeqs_dom_mem_omega h.seq, fun n hn hsn ↦ ?_⟩
  obtain ⟨t, k, ht, hk, hak, hd, he, -⟩ := exists_branch hG h hs hn
    fun h ↦ ZFSet.mem_irrefl _ (hsn h)
  have hp := pair_apply_mem hgi ((dom_eq_of_isFunc hgf).symm ▸ hn)
  rw [he]
  exact hall t ht k (mem_tail.mpr ⟨hk, hak⟩) n (mem_dom.mpr ⟨_, hp⟩) _ (mem_ran.mpr ⟨_, hp⟩) hp hd

/-- The values of the generic real beyond the stem of a condition of the filter lie in its
infinite part. -/
theorem real_mem_part (hG : IsGeneric (towerPoset hH) G) (h : HCond N H s B) (hs : code s B ∈ G)
    (hn : n ∈ ZFSet.omega) (hsn : dom s ⊆ n) : apply (real N G) n ∈ B := by
  obtain ⟨t, k, -, hk, -, -, he, -⟩ := exists_branch hG h hs hn
    fun h ↦ ZFSet.mem_irrefl _ (hsn h)
  exact he ▸ hk

/-- If the coideal contains a subset of each of its members on which a property holds, the
property holds for almost all values of the generic real. -/
theorem real_almost (hG : IsGeneric (towerPoset hH) G) {R : ZFSet.{u} → Prop}
    (hR : Definable1 N R) (hd : ∀ X ∈ H, ∃ Y ∈ H, Y ⊆ X ∧ R Y) :
    ∃ m ∈ ZFSet.omega, ∃ Y ∈ H, R Y ∧ ∀ n ∈ ZFSet.omega, m ⊆ n → apply (real N G) n ∈ Y := by
  have hF : finSeqs ZFSet.omega.{u} ∈ N := finSeqs_mem_of_mem omega_mem
  have hHN := hH.mem
  obtain ⟨q, hq, ⟨s, hsF, B, hB, hRB, X, hX, hXB, rfl⟩, -⟩ := hG.meets_definable_denseBelow
    hG.one_mem (Q := fun q ↦ ∃ s ∈ finSeqs ZFSet.omega, ∃ B ∈ H, R B ∧ ∃ X ∈ H, X ⊆ B ∧
      q = code s X) (by zfdef [hR, dt_code (N := N) (.var 2) (.var 0)]) fun q hq _ ↦ by
      obtain ⟨s, A, h, rfl⟩ := (mem_towerP hH).mp hq
      obtain ⟨Y, hY, hYA, hRY⟩ := hd A h.part
      have hc := h.shrink hH hY hYA
      exact ⟨_, hc.mem_P hH, h.le_shrink hH hc hYA, s, h.seq, Y, hY, hRY, Y, hY, fun _ h ↦ h, rfl⟩
  obtain ⟨t, C, h, he⟩ := (mem_towerP hH).mp (hG.subset hq)
  refine ⟨dom t, finSeqs_dom_mem_omega h.seq, B, hB, hRB, fun n hn hm ↦ hXB ?_⟩
  have hk := real_mem_part hG h (he ▸ hq) hn hm
  have hXo := (hH.inf X hX).1
  obtain ⟨l, hl, hkl⟩ := (mem_code hsF hXo).mp
    (he ▸ (snoc_mem_code h.seq h.inf.1 (h.inf.1 hk)).mpr hk)
  obtain rfl := snoc_stem_inj h.seq hsF (h.inf.1 hk) (hXo hl) hkl
  exact snoc_inj h.seq (h.inf.1 hk) (hXo hl) hkl ▸ hl

/-- The range of the generic real is almost contained in or almost disjoint from every set of
the ground model. -/
theorem real_homogeneous (hG : IsGeneric (towerPoset hH) G) (hZ : Z ∈ N) :
    ∃ m ∈ ZFSet.omega, (∀ n ∈ ZFSet.omega, m ⊆ n → apply (real N G) n ∈ Z) ∨
      ∀ n ∈ ZFSet.omega, m ⊆ n → apply (real N G) n ∉ Z := by
  obtain ⟨m, hm, Y, -, h, hall⟩ := real_almost hG
    (R := fun Y ↦ (∀ k ∈ Y, k ∈ Z) ∨ ∀ k ∈ Y, k ∉ Z) (by zfdef) fun X hX ↦
      (hH.split X hX Z hZ).elim
        (fun h ↦ ⟨_, h, fun _ h ↦ (ZFSet.mem_inter.mp h).1, .inl fun _ h ↦
          (ZFSet.mem_inter.mp h).2⟩)
        fun h ↦ ⟨_, h, fun _ h ↦ (ZFSet.mem_sdiff.mp h).1, .inr fun _ h ↦
          (ZFSet.mem_sdiff.mp h).2⟩
  exact ⟨m, hm, h.imp (fun h n hn hmn ↦ h _ (hall n hn hmn)) fun h n hn hmn ↦ h _ (hall n hn hmn)⟩

/-- The range of the generic real is almost contained in every set which meets the members of the
coideal in members of the coideal. -/
theorem real_almost_mem (hG : IsGeneric (towerPoset hH) G) (hZ : Z ∈ N)
    (h : ∀ X ∈ H, X ∩ Z ∈ H) :
    ∃ m ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, m ⊆ n → apply (real N G) n ∈ Z := by
  obtain ⟨m, hm, Y, -, h, hall⟩ := real_almost hG (R := fun Y ↦ Y ⊆ Z) (by zfdef) fun X hX ↦
    ⟨_, h X hX, fun _ h ↦ (ZFSet.mem_inter.mp h).1, fun _ h ↦ (ZFSet.mem_inter.mp h).2⟩
  exact ⟨m, hm, fun n hn hmn ↦ h (hall n hn hmn)⟩

/-- Terms of the generic real beyond a stem increase. -/
theorem real_strictMono (hG : IsGeneric (towerPoset hH) G) {i j : ZFSet.{u}}
    (hj : j ∈ ZFSet.omega) (hij : i ∈ j) : apply (real N G) i ∈ apply (real N G) j := by
  obtain ⟨s, A, h, hs, hjs⟩ := exists_long_mem hG hj
  have hi : i ∈ dom s := (isOrdinal_omega.mem
    (finSeqs_dom_mem_omega h.seq)).isTransitive _ hjs hij
  obtain ⟨a, ha⟩ := mem_dom.mp hi
  obtain ⟨b, hb⟩ := mem_dom.mp hjs
  have hf := isFunction_of_isFunc (isFunc_real hG)
  rw [apply_eq_of_mem hf (mem_real.mpr ⟨s, A, h.toCond, hs, ha⟩),
    apply_eq_of_mem hf (mem_real.mpr ⟨s, A, h.toCond, hs, hb⟩)]
  exact (increasing_iff h.seq).mp h.incr _ _ hb _ _ ha hij

end Filter

end TopologyByExample.Forcing.CreatureTower
