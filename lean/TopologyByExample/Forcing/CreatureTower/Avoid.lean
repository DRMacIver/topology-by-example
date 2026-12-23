/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureTower.Real
import TopologyByExample.Forcing.CreatureTower.Thin
import TopologyByExample.Forcing.Laver.AgreementSlalomFinite
import TopologyByExample.Forcing.PartitionForcing.Table
import TopologyByExample.Forcing.PartitionForcing.Width

/-!
# Slaloms avoided along a generic real

Let `r` be the generic real of Mathias forcing relative to a selective coideal, and let `S` be a
sequence of finite sets in the extension with `S n ⊆ r n + 1`. Suppose that the size of `S n` is
bounded by a function, from the ground model, of the first `n` values of `r`. Then all but
countably many members `x` of a uniformly separated family of the ground model satisfy
`x (r n) ∉ S n` for almost all `n`.

By a fusion each one-term extension `t ⌢ k` of a stem decides the set with index `dom t`. For
fixed `t` the sets decided have bounded size, and thinning the values `k` leaves countably many
functions which are hit infinitely often. A second fusion does this for all `t`, and a third one,
for a single function, removes the finitely many bad `k`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CreatureTower

open TransitiveModel Mathias PartitionForcing

section Fusion

variable {N : Set ZFSet.{u}} [TransitiveModel N] {G : Set ZFSet.{u}}
  {H s t A B X p : ZFSet.{u}} {hH : Coideal N H}

/-- A fusion below a condition of the filter gives a condition of the filter. -/
theorem generic_fusion_below (hG : IsGeneric (towerPoset hH) G) (h₀ : HCond N H s A)
    (hp : code s A ∈ G) {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 N R)
    (hs : ∀ t X Y, Node s A t → X ⊆ A → HCond N H t X → HCond N H t Y → Y ⊆ X → R t X → R t Y)
    (hd : ∀ t X, Node s A t → X ⊆ A → HCond N H t X → ∃ Y, HCond N H t Y ∧ Y ⊆ X ∧ R t Y) :
    ∃ s' B, HCond N H s' B ∧ code s' B ∈ G ∧ Node s A s' ∧ B ⊆ A ∧
      ∀ t, Node s' B t → R t (tail t B) := by
  have hF : finSeqs ZFSet.omega.{u} ∈ N := finSeqs_mem_of_mem omega_mem
  have hHN := hH.mem
  have hf : Definable3 N Flat := (delta0_flat 0 1 2).toDefinablePred
  have hR' : Definable2 N (fun t B ↦ R t (tail t B)) := hR.app (.var 0) (dt_tail (.var 0) (.var 1))
  obtain ⟨q, hq, ⟨s', hsF, B, hB, rfl, hall⟩, hle⟩ := hG.meets_definable_denseBelow hp
    (Q := fun q ↦ ∃ s ∈ finSeqs ZFSet.omega, ∃ B ∈ H, q = code s B ∧
      ∀ t ∈ finSeqs ZFSet.omega, Flat s q t → R t (tail t B))
    (by zfdef [hf, hR', dt_code (N := N) (.var 1) (.var 0)]) fun q hq hqp ↦ by
      obtain ⟨v, X, hX, rfl, hv, hXA⟩ := h₀.of_le hH hqp
      obtain ⟨B, hB, hBX, hall⟩ := hFusion hH hX hR
        (fun t Y Z ht hY hZ hYX hZY ↦ hs t Y Z (hv.trans (ht.mono hXA) fun _ h ↦ h)
          (fun _ h ↦ hXA (hYX h)) hY hZ hZY)
        fun t Y ht hY hYX ↦ hd t Y (hv.trans (ht.mono hXA) fun _ h ↦ h) (fun _ h ↦ hXA (hYX h)) hY
      exact ⟨_, hB.mem_P hH, hX.le_shrink hH hB hBX, v, hX.seq, B, hB.part, rfl,
        fun t ht hf ↦ hall t ((node_iff hX.seq hB.inf.1 ht).mpr hf)⟩
  have hBo := (hH.inf B hB).1
  obtain ⟨v, B', h, he, hv, hBA⟩ := h₀.of_le hH hle
  obtain ⟨k, hk⟩ := nonempty_of_inf h.inf
  obtain ⟨l, hl, hkl⟩ := (mem_code hsF hBo).mp
    (he ▸ (snoc_mem_code h.seq h.inf.1 (h.inf.1 hk)).mpr hk)
  obtain rfl := snoc_stem_inj h.seq hsF (h.inf.1 hk) (hBo hl) hkl
  obtain rfl : B' = B := ZFSet.ext fun k ↦
    ⟨fun hk ↦ (snoc_mem_code hsF hBo (h.inf.1 hk)).mp
      (he ▸ (snoc_mem_code hsF h.inf.1 (h.inf.1 hk)).mpr hk),
      fun hk ↦ (snoc_mem_code hsF h.inf.1 (hBo hk)).mp
        (he ▸ (snoc_mem_code hsF hBo (hBo hk)).mpr hk)⟩
  refine ⟨_, _, h, hq, hv, hBA, fun t ht ↦ ?_⟩
  have hts := ht.seq hsF hBo
  exact hall t hts ((node_iff hsF hBo hts).mp ht)

end Fusion

/-! ### Decided lists -/

section Decide

variable {N : Set ZFSet.{u}} [TransitiveModel N]
  {H D W 𝒳 s t u v A B X Y n k a b c x p q : ZFSet.{u}} (hH : Coideal N H)

/-- The set `a` consists of numbers at most the last term of `u`, and its size is at most the value
of `W` at the sequence without the last term. -/
private def Small (N : Set ZFSet.{u}) (W u a : ZFSet.{u}) : Prop :=
  ∀ t ∈ finSeqs ZFSet.omega, ∀ k ∈ ZFSet.omega, u = snoc t k →
    a ⊆ insert k k ∧ ∃ b ∈ ZFSet.omega, ZFSet.pair t b ∈ W ∧ HasInjectionIn N a b

private theorem definable_small (hW : W ∈ N) : Definable2 N (Small N W) := by
  have hi := definable_hasInjectionIn (V := N)
  have hF : finSeqs ZFSet.omega.{u} ∈ N := finSeqs_mem_of_mem omega_mem
  have hs := definable_snoc3 (N := N)
  unfold Small
  zfdef [hi, hs]

omit [TransitiveModel N] in
private theorem small_iff (hW : ZFSet.IsFunc (finSeqs ZFSet.omega) ZFSet.omega W)
    (ht : t ∈ finSeqs ZFSet.omega) (hk : k ∈ ZFSet.omega) :
    Small N W (snoc t k) a ↔ a ⊆ insert k k ∧ HasInjectionIn N a (apply W t) := by
  have hWi := isFunction_of_isFunc hW
  constructor
  · intro h
    obtain ⟨h1, b, -, hb, h2⟩ := h t ht k hk rfl
    exact ⟨h1, (apply_eq_of_mem hWi hb).symm ▸ h2⟩
  · rintro ⟨h1, h2⟩ t' ht' k' hk' he
    obtain rfl := snoc_stem_inj ht ht' hk hk' he
    obtain rfl := snoc_inj ht hk hk' he
    exact ⟨h1, _, apply_mem_codomain hW ht,
      pair_apply_mem hWi ((dom_eq_of_isFunc hW).symm ▸ ht), h2⟩

/-- The value with index the length of `u` without its last term is densely decided to be `a`,
unless it is not small. -/
private def Settled (hH : Coideal N H) (D W u a q : ZFSet.{u}) : Prop :=
  ∀ v, (towerPoset hH).Le v q → ∃ w, (towerPoset hH).Le w v ∧ ∃ a' ∈ powersetIn N ZFSet.omega,
    ∃ t ∈ finSeqs ZFSet.omega, ∃ k ∈ ZFSet.omega, u = snoc t k ∧
      ZFSet.pair w (ZFSet.pair (dom t) a') ∈ D ∧ (Small N W u a' → a' = a)

private theorem Settled.below (h : Settled hH D W u a q)
    (hp : (towerPoset hH).Le p q) : Settled hH D W u a p := fun v hv ↦ h v (hv.trans hp)

private theorem definable_settled (hD : D ∈ N) (hW : W ∈ N) :
    Definable3 N (Settled hH D W) := by
  have hP := (towerPoset hH).P_mem
  have hle := definable_le (towerPoset hH)
  have hi := definable_small hW
  have hs := definable_snoc3 (N := N)
  have hF : finSeqs ZFSet.omega.{u} ∈ N := finSeqs_mem_of_mem omega_mem
  have hZ : powersetIn N ZFSet.omega.{u} ∈ N := powersetIn_mem omega_mem
  have h1 : Definable3 N (fun u a q ↦ ∀ v ∈ (towerPoset hH).P,
      (towerPoset hH).Le v q → ∃ w ∈ (towerPoset hH).P, (towerPoset hH).Le w v ∧
        ∃ a' ∈ powersetIn N ZFSet.omega, ∃ t ∈ finSeqs ZFSet.omega, ∃ k ∈ ZFSet.omega,
          u = snoc t k ∧ ZFSet.pair w (ZFSet.pair (dom t) a') ∈ D ∧
            (Small N W u a' → a' = a)) := by
    zfdef [hle, hi, hs]
  exact h1.of_iff fun ρ _ ↦
    ⟨fun h v hv ↦ let ⟨w, _, h⟩ := h v hv.mem_left hv; ⟨w, h⟩,
      fun h v _ hv ↦ let ⟨w, h⟩ := h v hv; ⟨w, h.1.mem_left, h⟩⟩

/-- A one-term extension decides a small set after shrinking its infinite part. -/
private theorem exists_settled (hD : Table (towerPoset hH) p (powersetIn N ZFSet.omega) D)
    (hW : W ∈ N) (hWf : ZFSet.IsFunc (finSeqs ZFSet.omega) ZFSet.omega W)
    (h : HCond N H (snoc t k) X) (ht : t ∈ finSeqs ZFSet.omega) (hk : k ∈ ZFSet.omega)
    (hp : (towerPoset hH).Le (code (snoc t k) X) p) :
    ∃ Y, HCond N H (snoc t k) Y ∧ Y ⊆ X ∧ ∃ a ∈ powersetIn N ZFSet.omega,
      Small N W (snoc t k) a ∧ Settled hH D W (snoc t k) a (code (snoc t k) Y) := by
  let P := towerPoset hH
  have hZ : powersetIn N ZFSet.omega.{u} ∈ N := powersetIn_mem omega_mem
  have hbω := apply_mem_codomain hWf ht
  let L := AgreementSlalom.lists N k (apply W t)
  have : Finite ↥L := (AgreementSlalom.finite_lists (M := N) (b := apply W t) hk).to_subtype
  have hset := definable_settled hH hD.mem hW
  have huN : snoc t k ∈ N := trans (finSeqs_mem_of_mem omega_mem) h.seq
  let E (a : ↥L) := ZFSet.sep (fun q ↦ Settled hH D W (snoc t k) a.val q) P.P
  have h0 : (∅ : ZFSet.{u}) ∈ L := ⟨(mem_powersetIn omega_mem).mpr
    ⟨empty_mem N, ZFSet.empty_subset _⟩, ZFSet.empty_subset _,
      hasInjectionIn_of_subset (empty_mem N) (ZFSet.empty_subset _)⟩
  obtain ⟨Y, hY, hYX, a, ha⟩ := hExists_colour hH h E
    (fun a ↦ by
      have haN : a.val ∈ N := trans hZ a.property.1
      exact sep_mem_of_definable (by zfdef [hset]) P.P_mem) fun r hr ↦ by
      obtain ⟨w, hwr, a, ha⟩ := hD.dense (dom t) (finSeqs_dom_mem_omega ht) r (hr.trans hp)
      have haZ := (hD.sub _ _ _ ha).2.2
      by_cases hs : Small N W (snoc t k) a
      · obtain ⟨h1, h2⟩ := (small_iff hWf ht hk).mp hs
        exact ⟨⟨a, haZ, h1, h2⟩, w, ZFSet.mem_sep.mpr ⟨hwr.mem_left, fun v hv ↦
          ⟨v, .refl hv.mem_left, a, haZ, t, ht, k, hk, rfl, hD.down _ _ _ _ ha hv, fun _ ↦ rfl⟩⟩,
          hwr⟩
      · exact ⟨⟨∅, h0⟩, w, ZFSet.mem_sep.mpr ⟨hwr.mem_left, fun v hv ↦
          ⟨v, .refl hv.mem_left, a, haZ, t, ht, k, hk, rfl, hD.down _ _ _ _ ha hv,
            fun h ↦ (hs h).elim⟩⟩, hwr⟩
  refine ⟨Y, hY, hYX, a.val, a.property.1, (small_iff hWf ht hk).mpr a.property.2, fun v hv ↦ ?_⟩
  obtain ⟨d, hd, w, -, hwv, hwd⟩ := ha v hv
  obtain ⟨w', hw', h'⟩ := (ZFSet.mem_sep.mp hd).2 w hwd
  exact ⟨w', hw'.trans hwv, h'⟩

/-- The set decided at the one-term extension of `t` by `k` does not contain `x k`. -/
private def Esc (hH : Coideal N H) (D W B t k x : ZFSet.{u}) : Prop :=
  ∃ a ∈ powersetIn N ZFSet.omega,
    Settled hH D W (snoc t k) a (code (snoc t k) (tail (snoc t k) B)) ∧
      ∀ c ∈ ZFSet.omega, ZFSet.pair k c ∈ x → c ∉ a

private theorem definable_esc (hD : D ∈ N) (hW : W ∈ N) (hB : B ∈ N) :
    Definable3 N (Esc hH D W B) := by
  have hZ : powersetIn N ZFSet.omega.{u} ∈ N := powersetIn_mem omega_mem
  have hs : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦ Settled hH D W (snoc (ρ 1) (ρ 2)) (ρ 0)
      (code (snoc (ρ 1) (ρ 2)) (tail (snoc (ρ 1) (ρ 2)) B))) := by
    have h := dt_snoc (N := N) (.var 1) (.var 2)
    exact (definable_settled hH hD hW).app h (.var 0) (dt_code h (dt_tail h (.const hB)))
  unfold Esc
  zfdef [hs]

/-- Thinning the values following one stem. -/
private theorem exists_escapes (hD : D ∈ N) (hW : W ∈ N)
    (hWf : ZFSet.IsFunc (finSeqs ZFSet.omega) ZFSet.omega W) (hB : HCond N H s B)
    (hdec : ∀ u, Node s B u → ∀ t ∈ finSeqs ZFSet.omega, ∀ k ∈ ZFSet.omega, u = snoc t k →
      ∃ a ∈ powersetIn N ZFSet.omega, Small N W u a ∧ Settled hH D W u a (code u (tail u B)))
    (hX : 𝒳 ∈ N) (hsub : 𝒳 ⊆ omegaFunsIn N)
    (hbd : ∀ x ∈ 𝒳, ∀ i ∈ ZFSet.omega, apply x i ⊆ i)
    (hsep : ∀ x ∈ 𝒳, ∀ y ∈ 𝒳, x ≠ y → ∃ k ∈ ZFSet.omega, ∀ t ∈ 𝒳, ∀ u ∈ 𝒳,
      apply t k = apply x k → apply u k = apply y k →
      ∀ i ∈ ZFSet.omega, k ⊆ i → apply t i ≠ apply u i)
    (ht : Node s B t) (hc : HCond N H t X) (hXB : X ⊆ B) :
    ∃ Y, HCond N H t Y ∧ Y ⊆ X ∧ ∃ C ∈ powersetIn N 𝒳, IsCountableIn N C ∧
      ∀ x ∈ 𝒳, x ∉ C → ∃ m ∈ ZFSet.omega, ∀ k ∈ Y, m ⊆ k → Esc hH D W B t k x := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hP := powersetIn_mem hω
  have hb := apply_mem_codomain hWf hc.seq
  have htN : t ∈ N := trans (finSeqs_mem_of_mem omega_mem) hc.seq
  have hR : Definable2 N (fun k a ↦ Small N W (snoc t k) a ∧
      Settled hH D W (snoc t k) a (code (snoc t k) (tail (snoc t k) B))) := by
    have h := dt_snoc (N := N) (.const htN) (.var 0)
    exact ((definable_small hW).app h (.var 1)).and
      ((definable_settled hH hD hW).app h (.var 1) (dt_code h (dt_tail h (.const hB.mem))))
  obtain ⟨A, hA, hAf, hAs⟩ := Singular.select_rel hc.mem hP hR fun k hk ↦
    hdec _ (.step ht (hXB hk) (hc.above k hk)) t hc.seq k (hc.inf.1 hk) rfl
  have hAk {k} (hk : k ∈ X) := pair_apply_mem (isFunction_of_isFunc hAf)
    ((dom_eq_of_isFunc hAf).symm ▸ hk)
  obtain ⟨Y, hY, hYX, C, hC, hCX, hCi, hav⟩ := thin hH hX hsub hbd hsep hc.part hA hb fun k hk ↦
    ((small_iff hWf hc.seq (hc.inf.1 hk)).mp (hAs _ _ (hAk hk)).1).2
  refine ⟨Y, hc.shrink hH hY hYX, hYX, C, (mem_powersetIn hX).mpr ⟨hC, hCX⟩,
    hasInjectionIn_trans hC (trans hω hb) hω hCi
      (hasInjectionIn_of_subset (trans hω hb) (isOrdinal_omega.isTransitive _ hb)),
    fun x hx hxC ↦ ?_⟩
  obtain ⟨m, hm, h⟩ := hav x hx hxC
  refine ⟨m, hm, fun k hk hmk ↦ ⟨_, (ZFSet.pair_mem_prod.mp (hAf.1 (hAk (hYX hk)))).2,
    (hAs _ _ (hAk (hYX hk))).2, fun c _ hkc hca ↦ h k hk hmk ?_⟩⟩
  rwa [apply_eq_of_mem (isFunction_of_isFunc (mem_omegaFunsIn.mp (hsub hx)).2) hkc]

end Decide

/-! ### The slalom along the generic real -/

section Generic

variable (M : CTM.{u}) {H : ZFSet.{u}} {hH : Coideal M.carrier H} {G : Set ZFSet.{u}}
  (hG : IsGeneric (towerPoset hH) G) {S W 𝒳 : ZFSet.{u}}

include hG in
/-- **Avoidance.** Let `S` be a sequence of finite sets of the extension, such that `S n` consists
of numbers at most the value of the generic real at `n`, and has size at most the value of a
function of the ground model at the first `n` values of the generic real. Then outside a countable
set of the ground model, the members of a uniformly separated family of the ground model avoid
almost all sets of the sequence along the generic real. -/
theorem avoid (h𝒳 : 𝒳 ∈ M.carrier) (hsub : 𝒳 ⊆ omegaFunsIn M.carrier)
    (hbd : ∀ x ∈ 𝒳, ∀ i ∈ ZFSet.omega, apply x i ⊆ i)
    (hsep : ∀ x ∈ 𝒳, ∀ y ∈ 𝒳, x ≠ y → ∃ k ∈ ZFSet.omega, ∀ t ∈ 𝒳, ∀ u ∈ 𝒳,
      apply t k = apply x k → apply u k = apply y k →
      ∀ i ∈ ZFSet.omega, k ⊆ i → apply t i ≠ apply u i)
    (hS : S ∈ (M.extend _ hG).carrier) (ha : IsFunction S) (hdom : dom S = ZFSet.omega)
    (hW : W ∈ M.carrier) (hWf : ZFSet.IsFunc (finSeqs ZFSet.omega) ZFSet.omega W)
    (hsl : ∀ n ∈ ZFSet.omega,
      apply S n ⊆ insert (apply (real M.carrier G) n) (apply (real M.carrier G) n) ∧
        ∀ t ∈ finSeqs ZFSet.omega, dom t = n → t ⊆ real M.carrier G →
          HasInjectionIn (M.extend _ hG).carrier (apply S n) (apply W t)) :
    ∃ C ∈ M.carrier, C ⊆ 𝒳 ∧ IsCountableIn M.carrier C ∧
      ∀ x ∈ 𝒳, x ∉ C → ∃ m ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, m ⊆ n →
        apply x (apply (real M.carrier G) n) ∉ apply S n := by
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hF : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem omega_mem
  have hZ : powersetIn M.carrier ZFSet.omega.{u} ∈ M.carrier := powersetIn_mem hω
  have hPX := powersetIn_mem h𝒳
  have hr := isFunc_real hG
  have hSd {n} (hn : n ∈ ZFSet.omega) := pair_apply_mem ha (hdom.symm ▸ hn)
  have hSn {n} (hn : n ∈ ZFSet.omega) : apply S n ∈ (M.extend _ hG).carrier :=
    apply_mem hS (trans omega_mem hn)
  have hSf : ZFSet.IsFunc ZFSet.omega (powersetIn M.carrier ZFSet.omega) S :=
by
    have hm {n} (hn : n ∈ ZFSet.omega) : apply S n ∈ powersetIn M.carrier ZFSet.omega := by
      have hk := apply_mem_codomain hr hn
      exact (AgreementSlalom.mem_lists hk (ZFSet.omega_succ hk) (hsl n hn).1
        (hasInjectionIn_of_subset (hSn hn) (hsl n hn).1)).1
    refine ⟨fun z hz ↦ ?_, fun n hn ↦ ⟨_, hSd hn, fun y hy ↦ (apply_eq_of_mem ha hy).symm⟩⟩
    obtain ⟨n, y, rfl⟩ := ha.1 z hz
    have hn : n ∈ ZFSet.omega := hdom ▸ mem_dom.mpr ⟨y, hz⟩
    exact ZFSet.pair_mem_prod.mpr ⟨hn, apply_eq_of_mem ha hz ▸ hm hn⟩
  obtain ⟨p, hp, D, hD, hDS⟩ := exists_table hG hZ hS hSf
  obtain ⟨s₀, B₀, h₀, rfl⟩ := (mem_towerP hH).mp (hG.subset hp)
  -- the first fusion decides the sets
  have hsm := definable_small hW
  have hset := definable_settled hH hD.mem hW
  obtain ⟨s, B, hB, hBG, hsB, hBB, hdec⟩ := generic_fusion_below hG h₀ hp
    (R := fun u X ↦ ∀ t ∈ finSeqs ZFSet.omega, ∀ k ∈ ZFSet.omega, u = snoc t k →
      ∃ a ∈ powersetIn M.carrier ZFSet.omega, Small M.carrier W u a ∧
        Settled hH D W u a (code u X))
    (by
      have h1 : Definable3 M.carrier (fun a u X ↦ Settled hH D W u a (code u X)) :=
        hset.app (.var 1) (.var 0) (dt_code (.var 1) (.var 2))
      have hs := definable_snoc3 (N := M.carrier)
      zfdef [hsm, h1, hs])
    (fun u X Y _ _ hX hY hYX h t ht k hk he ↦ by
      obtain ⟨a, ha, h1, h2⟩ := h t ht k hk he
      exact ⟨a, ha, h1, h2.below hH (hX.le_shrink hH hY hYX)⟩) fun u X hu hXB hX ↦ by
      by_cases he : ∃ t ∈ finSeqs ZFSet.omega, ∃ k ∈ ZFSet.omega, u = snoc t k
      swap
      · exact ⟨X, hX, fun _ h ↦ h, fun t ht k hk h ↦ (he ⟨t, ht, k, hk, h⟩).elim⟩
      obtain ⟨t, ht, k, hk, rfl⟩ := he
      obtain ⟨Y, hY, hYX, h⟩ := exists_settled hH hD hW hWf hX ht hk (h₀.le hH hX hu hXB)
      exact ⟨Y, hY, hYX, fun _ _ _ _ _ ↦ h⟩
  have hesc := definable_esc hH hD.mem hW hB.mem
  -- the second fusion thins the values
  obtain ⟨s', B', hB', hBG', hsB', hBB', hall⟩ := generic_fusion_below hG hB hBG
    (R := fun t X ↦ ∃ C ∈ powersetIn M.carrier 𝒳, IsCountableIn M.carrier C ∧ ∀ x ∈ 𝒳, x ∉ C →
      ∃ m ∈ ZFSet.omega, ∀ k ∈ X, m ⊆ k → Esc hH D W B t k x)
    (by
      have hc := definable1_isCountableIn (M := M.carrier)
      zfdef [hesc, hc])
    (fun t X Y _ _ _ _ hYX ⟨C, hC, h1, h2⟩ ↦ ⟨C, hC, h1, fun x hx hxC ↦
      let ⟨m, hm, h⟩ := h2 x hx hxC
      ⟨m, hm, fun k hk ↦ h k (hYX hk)⟩⟩) fun t X ht hXB hX ↦
      exists_escapes hH hD.mem hW hWf hB hdec h𝒳 hsub hbd hsep ht hX hXB
  have hI := nodes_mem hB'.toCond
  have hN {t} : t ∈ nodes s' B' ↔ Node s' B' t := mem_nodes hB'.seq hB'.inf.1
  have hc := definable1_isCountableIn (M := M.carrier)
  obtain ⟨f, hf, hff, hfs⟩ := Singular.select_rel hI hPX
    (R := fun t C ↦ IsCountableIn M.carrier C ∧ ∀ x ∈ 𝒳, x ∉ C →
      ∃ m ∈ ZFSet.omega, ∀ k ∈ tail t B', m ⊆ k → Esc hH D W B t k x)
    (by
      have hB'M := hB'.mem
      have h1 : Definable2 M.carrier (fun t C ↦ ∀ x ∈ 𝒳, x ∉ C →
          ∃ m ∈ ZFSet.omega, ∀ k ∈ B', Above t k → m ⊆ k → Esc hH D W B t k x) := by
        have ha : Definable2 M.carrier Above := (delta0_above 0 1).toDefinablePred
        zfdef [hesc, ha]
      exact ((hc.reindex (fun _ ↦ 1)).and h1).of_iff fun ρ _ ↦ and_congr_right fun _ ↦
        forall₂_congr fun x _ ↦ imp_congr_right fun _ ↦ exists_congr fun m ↦
          and_congr_right fun _ ↦ forall_congr' fun k ↦
            ⟨fun h hk ↦ h (mem_tail.mp hk).1 (mem_tail.mp hk).2,
              fun h h1 h2 ↦ h (mem_tail.mpr ⟨h1, h2⟩)⟩)
    fun t ht ↦ hall t (hN.mp ht)
  have hfi := isFunction_of_isFunc hff
  have hrf {K} (h : K ∈ ran f) : K ⊆ 𝒳 ∧ IsCountableIn M.carrier K := by
    obtain ⟨t, ht⟩ := mem_ran.mp h
    exact ⟨((mem_powersetIn h𝒳).mp (ZFSet.pair_mem_prod.mp (hff.1 ht)).2).2, (hfs _ _ ht).1⟩
  have hIc : IsCountableIn M.carrier (dom f) := by
    rw [dom_eq_of_isFunc hff]
    exact isCountableIn_of_subset hI hF ZFSet.sep_subset isCountableIn_finSeqs_omega
  refine ⟨ZFSet.sUnion (ran f), sUnion_mem (ran_mem hf), fun x hx ↦ ?_,
    isCountableIn_sUnion_of_isCountableIn (ran_mem hf)
      (countable_ran_of_isFunction hf hfi hIc) fun _ h ↦ (hrf h).2, fun x hx hxC ↦ ?_⟩
  · obtain ⟨K, h1, h2⟩ := ZFSet.mem_sUnion.mp hx
    exact (hrf h1).1 h2
  have hxM := trans h𝒳 hx
  have hxf := (mem_omegaFunsIn.mp (hsub hx)).2
  -- the third fusion removes the bad values
  obtain ⟨u, E, hE, hEG, hsu, hEB, hall'⟩ := generic_fusion_below hG hB' hBG'
    (R := fun t X ↦ ∀ k ∈ X, Esc hH D W B t k x) (by zfdef [hesc])
    (fun t X Y _ _ _ _ hYX h k hk ↦ h k (hYX hk)) fun t X ht hXB hX ↦ by
      have hp := pair_apply_mem hfi ((dom_eq_of_isFunc hff).symm ▸ hN.mpr ht)
      obtain ⟨m, hm, h⟩ := (hfs _ _ hp).2 x hx fun h ↦
        hxC (ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨t, hp⟩, h⟩)
      exact ⟨_, hX.shrink hH (hH.beyond_mem hX.part hm) beyond_subset, beyond_subset,
        fun k hk ↦ h k (hX.toCond.subset_tail hXB (beyond_subset hk))
          ((isOrdinal_omega.mem (hX.inf.1 (beyond_subset hk))).isTransitive _ (mem_beyond.mp hk).2)⟩
  refine ⟨dom u, finSeqs_dom_mem_omega hE.seq, fun n hn hun ↦ ?_⟩
  obtain ⟨t, k, ht, hk, hak, hd, he, hkG⟩ := exists_branch hG hE hEG hn
    fun h ↦ ZFSet.mem_irrefl _ (hun h)
  obtain ⟨a, haZ₀, hdec', hav⟩ := hall' t ht k (mem_tail.mpr ⟨hk, hak⟩)
  have hts : Node s B t := hsB'.trans
    ((hsu.trans (ht.mono hEB) fun _ h ↦ h).mono hBB') fun _ h ↦ h
  have hkB : k ∈ B := hBB' (hEB hk)
  have hc1 := hB.node hH (.step hts hkB hak)
  have hc2 := hE.node hH (.step ht hk hak)
  have hqG : code (snoc t k) (tail (snoc t k) B) ∈ G := hG.upward hkG (hc1.mem_P hH)
    (hc1.le_shrink hH hc2 (tail_mono fun _ h ↦ hBB' (hEB h)))
  have htF := ht.seq hE.seq hE.inf.1
  have hkω := hE.inf.1 hk
  have huM : snoc t k ∈ M.carrier := trans hF hc1.seq
  obtain ⟨w, hwG, ⟨a', haZ, t', ht', k', hk', he', hwD, hw⟩, -⟩ :=
    hG.meets_definable_denseBelow hqG
      (Q := fun w ↦ ∃ a' ∈ powersetIn M.carrier ZFSet.omega, ∃ t' ∈ finSeqs ZFSet.omega,
        ∃ k' ∈ ZFSet.omega, snoc t k = snoc t' k' ∧ ZFSet.pair w (ZFSet.pair (dom t') a') ∈ D ∧
          (Small M.carrier W (snoc t k) a' → a' = a)) (by
        have haM : a ∈ M.carrier := trans hZ haZ₀
        have hDM := hD.mem
        have hs := definable_snoc3 (N := M.carrier)
        zfdef [hsm, hs]) fun v _ hv ↦ by
      obtain ⟨w, hw, h⟩ := hdec' v hv
      exact ⟨w, hw.mem_left, hw, h⟩
  obtain rfl := snoc_stem_inj htF ht' hkω hk' he'
  have hSa : apply S n = a' := by
    rw [← hd]
    exact apply_eq_of_mem ha (hDS w hwG _ hwD)
  have htr : t ⊆ real M.carrier G := fun z hz ↦ by
    obtain ⟨i, y, rfl⟩ := (finSeqs_isFunction htF).1 z hz
    exact mem_real.mpr ⟨_, _, hc2.toCond, hkG, mem_snoc.mpr (.inr hz)⟩
  have hsma : Small M.carrier W (snoc t k) a' := (small_iff hWf htF hkω).mpr <| by
    obtain ⟨h1, h2⟩ := hsl n hn
    rw [he, hSa] at h1
    have h2 := h2 t htF hd htr
    rw [hSa] at h2
    exact (AgreementSlalom.mem_lists hkω (apply_mem_codomain hWf htF) h1 h2).2
  rw [he, hSa, hw hsma]
  exact hav _ (apply_mem_codomain hxf hkω) (pair_apply_mem (isFunction_of_isFunc hxf)
    ((dom_eq_of_isFunc hxf).symm ▸ hkω))

end Generic

end TopologyByExample.Forcing.CreatureTower
