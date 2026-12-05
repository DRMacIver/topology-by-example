import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_1.I3_1_27
import Engelking.Ch3.S3_1.I3_1_27_a
import Engelking.Ch3.S3_6.I3_6_9

/-!
# Engelking 3.6.10: the Čech–Stone compactification of the countable ordinals

Statements for item 3.6.10 (items/3.6.json). The space `W` of ordinals `≤ ω₁` and its subspace
`W₀ = W ∖ {ω₁}` are the glossary objects `OrdinalW` and `ordinalW0` (Example 3.1.27).

Strategy. The first claim is the extension property of Example 3.1.27.c, whose argument is
carried out below with private helpers. For the second claim, the inclusion `W₀ ⊆ W` extends to a
map `βW₀ → W`. Every continuous `W₀ → I` extends over `W` by the first claim, so this map is
injective, and it is surjective because `W₀` is dense in `W`. A continuous bijection from a
compact space to a Hausdorff space is a homeomorphism.
-/

open Set Topology unitInterval

namespace Engelking


/-! Strategy. The book reads 3.1.27.c off Theorem 3.2.1 (a dense subspace `A` of `X` and a
continuous map into a compact space extend iff preimages of disjoint closed sets have disjoint
closures) together with the closure property of 3.1.27.b. Those results are later in the book
or still unproved here, so the argument is carried out directly:

* `W₀` is dense in `W`, and the closures in `W` of disjoint closed subsets of `W₀` are disjoint
  (3.1.27.b, reproved below; the only point needing an argument is `ω₁`, where we use that two
  closed unbounded subsets of `ω₁` meet).
* For `f : W₀ → I` and `x ∈ W`, the closures of the images of the open neighbourhoods of `x`
  form a directed family of nonempty compact sets. Their intersection is a single point `F x`
  (two different points would separate the closures of two disjoint closed sets), and `F` is
  the continuous extension of `f`. -/

/-! ## Basic facts about `W` and `W₀` -/

/-- The point `ω₁` of `W`, the one point removed to obtain `W₀`. -/
private noncomputable def ow0Top : OrdinalW := ⟨Ordinal.omega 1, Set.mem_Iic.2 le_rfl⟩

/-- The point of `W` given by an ordinal `a ≤ ω₁`. -/
private def ow0Pt (a : Ordinal) (h : a ≤ Ordinal.omega 1) : OrdinalW := ⟨a, Set.mem_Iic.2 h⟩

private lemma ow0_lt_iff {x y : OrdinalW} : x < y ↔ x.1 < y.1 := Iff.rfl

private lemma ow0_le_iff {x y : OrdinalW} : x ≤ y ↔ x.1 ≤ y.1 := Iff.rfl

/-- Every point of `W₀` is below `ω₁`. -/
private lemma ow0_val_lt_omega (p : ↥ordinalW0) : p.1.1 < Ordinal.omega 1 :=
  lt_of_le_of_ne (Set.mem_Iic.1 p.1.2) p.2

/-- If `c ≠ 0` lies in an open set `O`, then some `y < c` satisfies `(y, c] ⊆ O`. -/
private lemma ow0_exists_Ioc_subset {c : OrdinalW} (hc : c ≠ ordinalWZero) {O : Set OrdinalW}
    (hO : IsOpen O) (hcO : c ∈ O) :
    ∃ y : OrdinalW, y < c ∧ {z : OrdinalW | y < z ∧ z ≤ c} ⊆ O := by
  obtain ⟨V, hVB, hcV, hVO⟩ :=
    (isBase_iff_forall_isNbhd.1 ordinalWBase_isBase).2 c O (show IsOpen O ∧ c ∈ O from ⟨hO, hcO⟩)
  rcases hVB with ⟨y, x, hyx, hV⟩ | hV
  · rw [hV] at hcV hVO
    obtain ⟨hyc, hcx⟩ := hcV
    exact ⟨y, hyc, fun z hz => hVO ⟨hz.1, hz.2.trans hcx⟩⟩
  · rw [Set.mem_singleton_iff] at hV
    rw [hV, Set.mem_singleton_iff] at hcV
    exact absurd hcV hc

/-- `W₀` is dense in `W`. -/
private lemma ow0_dense : Dense (ordinalW0 : Set OrdinalW) := by
  rw [dense_iff_inter_open]
  rintro U hU ⟨c, hcU⟩
  by_cases h : c.1 = Ordinal.omega 1
  · have hc0 : c ≠ ordinalWZero := by
      intro h0
      have h1 := congrArg Subtype.val h0
      exact (Ordinal.omega_pos 1).ne' (h.symm.trans h1)
    obtain ⟨y, hyc, hsub⟩ := ow0_exists_Ioc_subset hc0 hU hcU
    have hyω : y.1 < Ordinal.omega 1 := by
      have := ow0_lt_iff.1 hyc
      rwa [h] at this
    have hzlt : Order.succ y.1 < Ordinal.omega 1 := (Cardinal.isSuccLimit_omega 1).succ_lt hyω
    refine ⟨⟨Order.succ y.1, Set.mem_Iic.2 hzlt.le⟩, hsub ⟨?_, ?_⟩, ne_of_lt hzlt⟩
    · exact ow0_lt_iff.2 (Order.lt_succ _)
    · refine ow0_le_iff.2 ?_
      show Order.succ y.1 ≤ c.1
      rw [h]
      exact hzlt.le
  · exact ⟨c, hcU, h⟩

/-- A point of `W₀` lying in the closure (in `W`) of a closed subset `P` of `W₀` belongs to `P`. -/
private lemma ow0_mem_of_closure {P : Set ↥ordinalW0} (hP : IsClosed P) {x : OrdinalW}
    (hx : x ∈ ordinalW0) (h : x ∈ closure (Subtype.val '' P : Set OrdinalW)) :
    (⟨x, hx⟩ : ↥ordinalW0) ∈ P := by
  rw [← hP.closure_eq, closure_subtype]
  exact h

/-- If `ω₁` lies in the closure of `P ⊆ W₀`, then `P` is unbounded below `ω₁`. -/
private lemma ow0_unbounded {P : Set ↥ordinalW0} {α : Ordinal} (hα : α < Ordinal.omega 1)
    (hx : ow0Top ∈ closure (Subtype.val '' P : Set OrdinalW)) :
    ∃ p ∈ P, α < p.1.1 := by
  have hlt : ow0Pt α hα.le < ow0Top := ow0_lt_iff.2 hα
  have hO : IsOpen {z : OrdinalW | ow0Pt α hα.le < z ∧ z ≤ ow0Top} :=
    TopologicalSpace.isOpen_generateFrom_of_mem (Or.inl ⟨_, _, hlt, rfl⟩)
  obtain ⟨w, ⟨hwO, p, hpP, rfl⟩⟩ := mem_closure_iff.1 hx _ hO ⟨hlt, le_rfl⟩
  exact ⟨p, hpP, ow0_lt_iff.1 hwO.1⟩

/-- The club argument. Alternate choices from `P` and `Q` produce an increasing sequence
`t₀ < t₁ < …` below `ω₁`; its supremum `δ` is below `ω₁` and lies in both closures, hence in both
`P` and `Q`, which is impossible. -/
private lemma ow0_club_contra (P Q : Set ↥ordinalW0) (hP : IsClosed P) (hQ : IsClosed Q)
    (hPQ : Disjoint P Q) (gP gQ : Ordinal → ↥ordinalW0)
    (hgP : ∀ α, gP α ∈ P ∧ (α < Ordinal.omega 1 → α < (gP α).1.1))
    (hgQ : ∀ α, gQ α ∈ Q ∧ (α < Ordinal.omega 1 → α < (gQ α).1.1)) : False := by
  let t : ℕ → Ordinal := fun n => Nat.rec 0 (fun _ a => (gQ (gP a).1.1).1.1) n
  have ht0 : t 0 = 0 := rfl
  have htS : ∀ n, t (n + 1) = (gQ (gP (t n)).1.1).1.1 := fun n => rfl
  have hlt1 : ∀ n, t n < Ordinal.omega 1 := by
    intro n
    induction n with
    | zero => rw [ht0]; exact Ordinal.omega_pos 1
    | succ n _ => rw [htS]; exact ow0_val_lt_omega _
  have hstep : ∀ n, t n < (gP (t n)).1.1 := fun n => (hgP _).2 (hlt1 n)
  have hstep2 : ∀ n, (gP (t n)).1.1 < t (n + 1) := fun n => by
    rw [htS]
    exact (hgQ _).2 (ow0_val_lt_omega _)
  have hmono : ∀ n, t n < t (n + 1) := fun n => (hstep n).trans (hstep2 n)
  have hbdd : BddAbove (Set.range t) :=
    ⟨Ordinal.omega 1, by rintro _ ⟨n, rfl⟩; exact (hlt1 n).le⟩
  have hδlt : (⨆ n, t n) < Ordinal.omega 1 := Ordinal.iSup_lt_omega_one hlt1
  set δ : Ordinal := ⨆ n, t n with hδdef
  have hδ0 : 0 < δ := lt_of_le_of_lt zero_le (lt_of_lt_of_le (hmono 0) (le_ciSup hbdd 1))
  have hδne : ow0Pt δ hδlt.le ≠ ordinalWZero := by
    intro h0
    exact hδ0.ne' (congrArg Subtype.val h0)
  have hne : ow0Pt δ hδlt.le ∈ ordinalW0 := ne_of_lt hδlt
  -- `δ` lies in the closure of `P` and of `Q`
  have hclosP : ow0Pt δ hδlt.le ∈
      closure (Subtype.val '' P : Set OrdinalW) := by
    refine mem_closure_iff.2 fun O hO hδO => ?_
    obtain ⟨y, hyδ, hsub⟩ := ow0_exists_Ioc_subset hδne hO hδO
    obtain ⟨n, hn⟩ := (lt_ciSup_iff hbdd).1 (ow0_lt_iff.1 hyδ)
    refine ⟨_, hsub ⟨ow0_lt_iff.2 (hn.trans (hstep n)), ow0_le_iff.2 ?_⟩, gP (t n), (hgP _).1, rfl⟩
    exact ((hstep2 n).le).trans (le_ciSup hbdd (n + 1))
  have hclosQ : ow0Pt δ hδlt.le ∈
      closure (Subtype.val '' Q : Set OrdinalW) := by
    refine mem_closure_iff.2 fun O hO hδO => ?_
    obtain ⟨y, hyδ, hsub⟩ := ow0_exists_Ioc_subset hδne hO hδO
    obtain ⟨n, hn⟩ := (lt_ciSup_iff hbdd).1 (ow0_lt_iff.1 hyδ)
    refine ⟨_, hsub ⟨ow0_lt_iff.2 (hn.trans (hmono n)), ow0_le_iff.2 (le_ciSup hbdd (n + 1))⟩,
      gQ (gP (t n)).1.1, (hgQ _).1, rfl⟩
  have hPδ := ow0_mem_of_closure hP hne hclosP
  have hQδ := ow0_mem_of_closure hQ hne hclosQ
  exact Set.disjoint_left.1 hPQ hPδ hQδ

/-- Two disjoint closed subsets of `W₀` have disjoint closures in `W` (3.1.27.b). -/
private lemma ow0_closure_disjoint (P Q : Set ↥ordinalW0) (hP : IsClosed P) (hQ : IsClosed Q)
    (hPQ : Disjoint P Q) :
    Disjoint (closure (Subtype.val '' P : Set OrdinalW))
      (closure (Subtype.val '' Q : Set OrdinalW)) := by
  rw [Set.disjoint_left]
  intro x hxP hxQ
  by_cases hx : x.1 = Ordinal.omega 1
  · have hxT : x = ow0Top := Subtype.ext hx
    rw [hxT] at hxP hxQ
    have hPunb : ∀ α : Ordinal, ∃ p : ↥ordinalW0, p ∈ P ∧ (α < Ordinal.omega 1 → α < p.1.1) := by
      intro α
      by_cases hα : α < Ordinal.omega 1
      · obtain ⟨p, hp, hlt⟩ := ow0_unbounded hα hxP
        exact ⟨p, hp, fun _ => hlt⟩
      · obtain ⟨p, hp, _⟩ := ow0_unbounded (Ordinal.omega_pos 1) hxP
        exact ⟨p, hp, fun h => absurd h hα⟩
    have hQunb : ∀ α : Ordinal, ∃ p : ↥ordinalW0, p ∈ Q ∧ (α < Ordinal.omega 1 → α < p.1.1) := by
      intro α
      by_cases hα : α < Ordinal.omega 1
      · obtain ⟨p, hp, hlt⟩ := ow0_unbounded hα hxQ
        exact ⟨p, hp, fun _ => hlt⟩
      · obtain ⟨p, hp, _⟩ := ow0_unbounded (Ordinal.omega_pos 1) hxQ
        exact ⟨p, hp, fun h => absurd h hα⟩
    choose gP hgP using hPunb
    choose gQ hgQ using hQunb
    exact ow0_club_contra P Q hP hQ hPQ gP gQ hgP hgQ
  · have hx0 : x ∈ ordinalW0 := hx
    exact Set.disjoint_left.1 hPQ (ow0_mem_of_closure hP hx0 hxP)
      (ow0_mem_of_closure hQ hx0 hxQ)

/-! ## Extending `f` by cluster values -/

/-- The neighbourhood images: the closure of the image under `f` of the points of `W₀` in `U`. -/
private def ow0NbhdImage (f : ↥ordinalW0 → unitInterval) (U : Set OrdinalW) : Set unitInterval :=
  closure (f '' {a : ↥ordinalW0 | (a : OrdinalW) ∈ U})

private lemma ow0NbhdImage_mono (f : ↥ordinalW0 → unitInterval) {U V : Set OrdinalW}
    (h : U ⊆ V) : ow0NbhdImage f U ⊆ ow0NbhdImage f V :=
  closure_mono (Set.image_mono fun _ ha => h ha)

private lemma ow0NbhdImage_nonempty (f : ↥ordinalW0 → unitInterval) {U : Set OrdinalW}
    (hU : IsOpen U) {x : OrdinalW} (hx : x ∈ U) : (ow0NbhdImage f U).Nonempty := by
  obtain ⟨y, hyW, hyU⟩ := ow0_dense.exists_mem_open hU ⟨x, hx⟩
  exact ⟨f ⟨y, hyW⟩, subset_closure ⟨⟨y, hyW⟩, hyU, rfl⟩⟩

/-- Compactness of `I`: a directed family of nonempty closed sets has nonempty intersection. -/
private lemma ow0_inter_nonempty {ι : Type*} [Nonempty ι] (K : ι → Set unitInterval)
    (hdir : Directed (· ⊇ ·) K) (hne : ∀ i, (K i).Nonempty) (hcl : ∀ i, IsClosed (K i)) :
    (⋂ i, K i).Nonempty :=
  IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed K hdir hne
    (fun i => (hcl i).isCompact) hcl

/-- Open neighbourhoods of a point `x` of `W`. -/
private abbrev ow0Nbhd (x : OrdinalW) := {U : Set OrdinalW // IsOpen U ∧ x ∈ U}

private instance ow0Nbhd_nonempty (x : OrdinalW) : Nonempty (ow0Nbhd x) :=
  ⟨⟨Set.univ, isOpen_univ, Set.mem_univ x⟩⟩

private lemma ow0Nbhd_directed (f : ↥ordinalW0 → unitInterval) (x : OrdinalW)
    (K : ow0Nbhd x → Set unitInterval) (hK : ∀ i, K i = ow0NbhdImage f i.1) :
    Directed (· ⊇ ·) K := by
  intro i j
  refine ⟨⟨i.1 ∩ j.1, (i.2.1.inter j.2.1), i.2.2, j.2.2⟩, ?_, ?_⟩
  · rw [hK, hK]
    exact ow0NbhdImage_mono f Set.inter_subset_left
  · rw [hK, hK]
    exact ow0NbhdImage_mono f Set.inter_subset_right

/-- Two distinct points cannot both be approached by `f` from a neighbourhood of `x`. -/
private lemma ow0_not_both_approach (f : ↥ordinalW0 → unitInterval) (hf : Continuous f)
    (x : OrdinalW) (s t : unitInterval) (hst : s < t)
    (hs : ∀ U : ow0Nbhd x, s ∈ ow0NbhdImage f U.1)
    (ht : ∀ U : ow0Nbhd x, t ∈ ow0NbhdImage f U.1) : False := by
  obtain ⟨a, hsa, hat⟩ := exists_between hst
  obtain ⟨b, hab, hbt⟩ := exists_between hat
  have hPc : IsClosed (f ⁻¹' Set.Iic a) := IsClosed.preimage hf isClosed_Iic
  have hQc : IsClosed (f ⁻¹' Set.Ici b) := IsClosed.preimage hf isClosed_Ici
  have hPQ : Disjoint (f ⁻¹' Set.Iic a) (f ⁻¹' Set.Ici b) := by
    rw [Set.disjoint_left]
    intro p hp hq
    exact absurd (lt_of_lt_of_le hab (show b ≤ f p from hq)) (not_lt.2 (show f p ≤ a from hp))
  have hdisj := ow0_closure_disjoint _ _ hPc hQc hPQ
  have hxP : x ∈ closure (Subtype.val '' (f ⁻¹' Set.Iic a) : Set OrdinalW) := by
    refine mem_closure_iff.2 fun O hO hxO => ?_
    obtain ⟨v, hvO, hvS⟩ := mem_closure_iff.1 (hs ⟨O, hO, hxO⟩) (Set.Iio a) isOpen_Iio hsa
    obtain ⟨a', ha'U, rfl⟩ := hvS
    exact ⟨a'.1, ha'U, a', (show f a' ≤ a from le_of_lt hvO), rfl⟩
  have hxQ : x ∈ closure (Subtype.val '' (f ⁻¹' Set.Ici b) : Set OrdinalW) := by
    refine mem_closure_iff.2 fun O hO hxO => ?_
    obtain ⟨v, hvO, hvS⟩ := mem_closure_iff.1 (ht ⟨O, hO, hxO⟩) (Set.Ioi b) isOpen_Ioi hbt
    obtain ⟨a', ha'U, rfl⟩ := hvS
    exact ⟨a'.1, ha'U, a', (show b ≤ f a' from le_of_lt hvO), rfl⟩
  exact Set.disjoint_left.1 hdisj hxP hxQ

/-- The extension of `f` over `W` is given by the unique point of the intersection of the
neighbourhood images. -/
private lemma ow0_inter_nonempty_all (f : ↥ordinalW0 → unitInterval) (x : OrdinalW) :
    (⋂ U : ow0Nbhd x, ow0NbhdImage f U.1).Nonempty := by
  have h := ow0_inter_nonempty (ι := ow0Nbhd x) (fun U => ow0NbhdImage f U.1)
    (ow0Nbhd_directed f x _ fun _ => rfl)
    (fun U => ow0NbhdImage_nonempty f U.2.1 U.2.2)
    (fun U => isClosed_closure)
  exact h

/-- Engelking 3.6.10, first claim: every continuous function `f : W₀ → I` is continuously extendable
over the ordinal space `W`. The argument is direct and does not use the later results of the book. -/
theorem ordinalW0_continuous_extendable (f : ↥ordinalW0 → I) (hf : Continuous f) :
    IsContinuouslyExtendable ordinalW0 f := by
  choose F hF using ow0_inter_nonempty_all f
  have hFmem : ∀ (x : OrdinalW) (U : ow0Nbhd x), F x ∈ ow0NbhdImage f U.1 :=
    fun x U => Set.mem_iInter.1 (hF x) U
  -- uniqueness: any point in all neighbourhood images equals `F x`
  have huniq : ∀ (x : OrdinalW) (s : unitInterval),
      (∀ U : ow0Nbhd x, s ∈ ow0NbhdImage f U.1) → s = F x := by
    intro x s hs
    by_contra hne
    rcases lt_or_gt_of_ne hne with h | h
    · exact ow0_not_both_approach f hf x s (F x) h hs (hFmem x)
    · exact ow0_not_both_approach f hf x (F x) s h (hFmem x) hs
  -- `F` extends `f`
  have hext : ∀ a : ↥ordinalW0, F a.1 = f a := fun a =>
    (huniq a.1 (f a) fun U => subset_closure ⟨a, U.2.2, rfl⟩).symm
  -- continuity of `F`
  have hcont : Continuous F := by
    refine continuous_def.2 fun V hV => isOpen_iff_mem_nhds.2 fun x hx => ?_
    obtain ⟨U, hUsub⟩ : ∃ U : ow0Nbhd x, ow0NbhdImage f U.1 ⊆ V := by
      by_contra hcon
      have hK : ∀ U : ow0Nbhd x, (ow0NbhdImage f U.1 ∩ Vᶜ).Nonempty := fun U => by
        by_contra hc
        exact hcon ⟨U, fun s hs => by by_contra hsV; exact hc ⟨s, hs, hsV⟩⟩
      have hdir : Directed (· ⊇ ·) (fun U : ow0Nbhd x => ow0NbhdImage f U.1 ∩ Vᶜ) := by
        intro i j
        refine ⟨⟨i.1 ∩ j.1, (i.2.1.inter j.2.1), i.2.2, j.2.2⟩, ?_, ?_⟩
        · exact Set.inter_subset_inter_left _ (ow0NbhdImage_mono f Set.inter_subset_left)
        · exact Set.inter_subset_inter_left _ (ow0NbhdImage_mono f Set.inter_subset_right)
      obtain ⟨s, hs⟩ := ow0_inter_nonempty (fun U : ow0Nbhd x => ow0NbhdImage f U.1 ∩ Vᶜ) hdir
        hK (fun U => by unfold ow0NbhdImage; exact isClosed_closure.inter hV.isClosed_compl)
      have hsU : ∀ U : ow0Nbhd x, s ∈ ow0NbhdImage f U.1 := fun U =>
        (Set.mem_iInter.1 hs U).1
      have hsV : s ∉ V := (Set.mem_iInter.1 hs ⟨Set.univ, isOpen_univ, Set.mem_univ x⟩).2
      exact hsV (huniq x s hsU ▸ hx)
    refine Filter.mem_of_superset (U.2.1.mem_nhds U.2.2) fun y hy => ?_
    exact hUsub (hFmem y ⟨U.1, U.2.1, hy⟩)
  exact ⟨F, hcont, funext fun a => hext a⟩


/-- Engelking 3.6.10 (helper for the statement "W = βW₀"): the subspace `W₀` of the ordinal space is
Tychonoff, so that its Čech–Stone compactification `βW₀` (`betaCompactification`) is defined. The book
takes `βW₀` for granted here; this lemma only records the hypothesis needed to name it. -/
theorem ordinalW0_isTychonoff : IsTychonoff ↥ordinalW0 := by
  have : T2Space OrdinalW := ordinalW_t2Space
  have : CompactSpace OrdinalW := (Engelking.isCompactSpace_iff.1 ordinalW_isCompactSpace).2
  exact Engelking.isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩

/-- Engelking 3.6.10, second claim: the ordinal space `W` is the Čech–Stone compactification of `W₀`.
Precisely, there is a homeomorphism `h` from `W` onto `βW₀` that restricts to the canonical map
`W₀ → βW₀` on `W₀`, so that `W` and `βW₀` agree as compactifications of `W₀`. -/
theorem ordinalW_eq_betaCompactification_ordinalW0 :
    ∃ h : OrdinalW ≃ₜ (betaCompactification ↥ordinalW0 ordinalW0_isTychonoff).Y,
      ∀ x : ↥ordinalW0, h (x : OrdinalW) = (betaCompactification ↥ordinalW0 ordinalW0_isTychonoff).c x := by
  have : T2Space OrdinalW := ordinalW_t2Space
  have : CompactSpace OrdinalW := (Engelking.isCompactSpace_iff.1 ordinalW_isCompactSpace).2
  -- the extension `φ : βW₀ → W` of the inclusion `W₀ ⊆ W`
  have hi : Continuous (Subtype.val : ↥ordinalW0 → OrdinalW) := continuous_subtype_val
  let φ : StoneCech ↥ordinalW0 → OrdinalW := stoneCechExtend hi
  have hφ : ∀ x : ↥ordinalW0, φ (stoneCechUnit x) = (x : OrdinalW) :=
    fun x => stoneCechExtend_stoneCechUnit hi x
  have hφc : Continuous φ := continuous_stoneCechExtend hi
  -- `φ` is injective, since continuous `W₀ → I` maps extend over `W` and so separate points of `βW₀`
  have hinj : Function.Injective φ := by
    intro p q hpq
    by_contra hne
    have hcp : IsClosed ({p} : Set (StoneCech ↥ordinalW0)) := isClosed_singleton
    have hcq : IsClosed ({q} : Set (StoneCech ↥ordinalW0)) := isClosed_singleton
    obtain ⟨f, hf0, hf1, hI⟩ := exists_continuous_zero_one_of_isClosed hcp hcq
      (Set.disjoint_singleton.2 hne)
    have hfp : f p = 0 := by simpa using hf0 (Set.mem_singleton p)
    have hfq : f q = 1 := by simpa using hf1 (Set.mem_singleton q)
    obtain ⟨g, hgc, hgne⟩ : ∃ g : StoneCech ↥ordinalW0 → unitInterval,
        Continuous g ∧ g p ≠ g q :=
      ⟨fun y => ⟨f y, hI y⟩, f.continuous.subtype_mk hI, fun h => by
        have := congrArg Subtype.val h
        simp [hfp, hfq] at this⟩
    have hgcU : Continuous (fun x : ↥ordinalW0 => g (stoneCechUnit x)) :=
      hgc.comp continuous_stoneCechUnit
    obtain ⟨G, hGc, hGres⟩ := ordinalW0_continuous_extendable _ hgcU
    have hGx : ∀ x : ↥ordinalW0, G (x : OrdinalW) = g (stoneCechUnit x) :=
      fun x => congrFun hGres x
    have hEq : G ∘ φ = g := stoneCech_hom_ext (hGc.comp hφc) hgc (funext fun x => by
      show G (φ (stoneCechUnit x)) = g (stoneCechUnit x)
      rw [hφ x]
      exact hGx x)
    have h1 : g p = G (φ p) := (congrFun hEq p).symm
    have h2 : g q = G (φ q) := (congrFun hEq q).symm
    exact hgne (by rw [h1, h2, hpq])
  -- `φ` is surjective: its range is closed and contains the dense set `W₀`
  have hsurj : Function.Surjective φ := by
    have hclosed : IsClosed (Set.range φ) := (isCompact_range hφc).isClosed
    have hsub : (ordinalW0 : Set OrdinalW) ⊆ Set.range φ := fun x hx =>
      ⟨stoneCechUnit (⟨x, hx⟩ : ↥ordinalW0), hφ ⟨x, hx⟩⟩
    intro y
    have hy : y ∈ closure (ordinalW0 : Set OrdinalW) := by
      rw [ow0_dense.closure_eq]
      exact Set.mem_univ y
    exact closure_minimal hsub hclosed hy
  -- a continuous bijection from a compact space onto a Hausdorff space is a homeomorphism
  let e : StoneCech ↥ordinalW0 ≃ OrdinalW := Equiv.ofBijective φ ⟨hinj, hsurj⟩
  have he : Continuous e := hφc
  let h0 : StoneCech ↥ordinalW0 ≃ₜ OrdinalW := Continuous.homeoOfEquivCompactToT2 he
  refine ⟨h0.symm, fun x => ?_⟩
  show h0.symm (x : OrdinalW) = stoneCechUnit x
  rw [Homeomorph.symm_apply_eq]
  exact (hφ x).symm

end Engelking
