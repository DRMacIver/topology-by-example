import Engelking.Glossary.Ch6
import Engelking.Ch2.S2_5.I2_5_4
import Engelking.Ch6.S6_2.I6_2_31
open Set Topology Filter
namespace Engelking

universe u

/-! Auxiliary construction. The book obtains the counterexample from 6.2.31 (the remainder `βN ∖ N`
is not extremally disconnected). That item is not yet proved in this project, so instead we build an
inverse sequence of finite discrete spaces whose limit is the convergent sequence `ω + 1`, which is not
extremally disconnected. The `i`-th space is `{0, …, i-1} ∪ {∞}` (the value `none` meaning "`≥ i`"),
and the bonding maps collapse everything `≥ j` to `none`. -/

/-- The `i`-th space of the auxiliary sequence: a discrete space with `i + 1` points. -/
private def famType (i : ℕ+) : Type u := ULift.{u} (Option (Fin (i : ℕ)))

private instance famTop (i : ℕ+) : TopologicalSpace (famType.{u} i) := ⊥

private instance famDiscrete (i : ℕ+) : DiscreteTopology (famType.{u} i) := ⟨rfl⟩

/-- Truncation of a point of `{0,…,σ-1} ∪ {∞}` to `{0,…,ρ-1} ∪ {∞}`. -/
private def trunc (σ ρ : ℕ+) : Option (Fin (σ : ℕ)) → Option (Fin (ρ : ℕ))
  | none => none
  | some k => if h : (k : ℕ) < (ρ : ℕ) then some ⟨k, h⟩ else none

/-- The point `p ∈ ℕ ∪ {∞}` (written `Option ℕ`) seen in the `i`-th space. -/
private def coord (p : Option ℕ) (i : ℕ+) : Option (Fin (i : ℕ)) :=
  match p with
  | none => none
  | some k => if h : k < (i : ℕ) then some ⟨k, h⟩ else none

private lemma trunc_comp (σ ρ τ : ℕ+) (h1 : τ ≤ ρ) (o : Option (Fin (σ : ℕ))) :
    trunc ρ τ (trunc σ ρ o) = trunc σ τ o := by
  cases o with
  | none => rfl
  | some k =>
    have hτρ : (τ : ℕ) ≤ (ρ : ℕ) := (PNat.coe_le_coe τ ρ).2 h1
    by_cases h2 : (k : ℕ) < (ρ : ℕ)
    · by_cases h3 : (k : ℕ) < (τ : ℕ)
      · simp [trunc, h2, h3]
      · simp [trunc, h2, h3]
    · have h3 : ¬ (k : ℕ) < (τ : ℕ) := fun h => h2 (lt_of_lt_of_le h hτρ)
      simp [trunc, h2, h3]

private lemma trunc_self (σ : ℕ+) (o : Option (Fin (σ : ℕ))) : trunc σ σ o = o := by
  cases o with
  | none => rfl
  | some k => simp [trunc]

private lemma coord_thread (p : Option ℕ) (σ ρ : ℕ+) (h : ρ ≤ σ) :
    trunc σ ρ (coord p σ) = coord p ρ := by
  cases p with
  | none => rfl
  | some k =>
    have hρσ : (ρ : ℕ) ≤ (σ : ℕ) := (PNat.coe_le_coe ρ σ).2 h
    by_cases h2 : k < (ρ : ℕ)
    · have h3 : k < (σ : ℕ) := lt_of_lt_of_le h2 hρσ
      simp [coord, trunc, h2, h3]
    · by_cases h3 : k < (σ : ℕ) <;> simp [coord, trunc, h2, h3]

/-- The auxiliary inverse sequence: bonds are truncations. -/
private def famSeq : InverseSequence (famType.{u}) where
  bond σ ρ x := ULift.up (trunc σ ρ x.down)
  continuous_bond _ _ _ := continuous_of_discreteTopology
  bond_comp σ ρ τ hτρ _ := by
    funext x
    exact congrArg ULift.up (trunc_comp σ ρ τ hτρ x.down)
  bond_self σ := by
    funext x
    exact congrArg ULift.up (trunc_self σ x.down)
  directed σ ρ := ⟨max σ ρ, le_max_left σ ρ, le_max_right σ ρ⟩

/-- A point `p` of `ℕ ∪ {∞}` as a thread of `famSeq`. -/
private def thr (p : Option ℕ) : famSeq.Limit :=
  ⟨fun i => ULift.up (coord p i), fun σ ρ h => congrArg ULift.up (coord_thread p σ ρ h)⟩

/-- The cylinder of threads whose `(k+1)`-st coordinate is `k`. -/
private def cyl (k : ℕ) : Set famSeq.Limit :=
  (fun x : famSeq.Limit => x.1 (Nat.succPNat k)) ⁻¹'
    {ULift.up (coord (some k) (Nat.succPNat k))}

private lemma isOpen_cyl (k : ℕ) : IsOpen (cyl k) :=
  ((continuous_apply (Nat.succPNat k)).comp continuous_subtype_val).isOpen_preimage _
    (isOpen_discrete _)

private def evenSet : Set famSeq.Limit := ⋃ (k : ℕ) (_ : Even k), cyl k

private def oddSet : Set famSeq.Limit := ⋃ (k : ℕ) (_ : Odd k), cyl k

private lemma isOpen_evenSet : IsOpen evenSet :=
  isOpen_iUnion fun k => isOpen_iUnion fun _ => isOpen_cyl k

private lemma isOpen_oddSet : IsOpen oddSet :=
  isOpen_iUnion fun k => isOpen_iUnion fun _ => isOpen_cyl k

/-- Two cylinders containing the same thread have the same index. -/
private lemma eq_of_mem_cyl {x : famSeq.Limit} {k m : ℕ} (hk : x ∈ cyl k) (hm : x ∈ cyl m) :
    k = m := by
  have hk' : x.1 (Nat.succPNat k) = ULift.up (coord (some k) (Nat.succPNat k)) := hk
  have hm' : x.1 (Nat.succPNat m) = ULift.up (coord (some m) (Nat.succPNat m)) := hm
  by_contra hne
  rcases lt_or_gt_of_ne hne with h | h
  · have hle : Nat.succPNat k ≤ Nat.succPNat m := by
      rw [← PNat.coe_le_coe, Nat.succPNat_coe, Nat.succPNat_coe]
      omega
    have key := x.2 (Nat.succPNat m) (Nat.succPNat k) hle
    change ULift.up (trunc (Nat.succPNat m) (Nat.succPNat k) (x.1 (Nat.succPNat m)).down) =
      x.1 (Nat.succPNat k) at key
    rw [hm', hk'] at key
    have hn : ¬ m < k + 1 := by omega
    simp [coord, trunc, Nat.succPNat_coe, hn] at key
  · have hle : Nat.succPNat m ≤ Nat.succPNat k := by
      rw [← PNat.coe_le_coe, Nat.succPNat_coe, Nat.succPNat_coe]
      omega
    have key := x.2 (Nat.succPNat k) (Nat.succPNat m) hle
    change ULift.up (trunc (Nat.succPNat k) (Nat.succPNat m) (x.1 (Nat.succPNat k)).down) =
      x.1 (Nat.succPNat m) at key
    rw [hm', hk'] at key
    have hn : ¬ k < m + 1 := by omega
    simp [coord, trunc, Nat.succPNat_coe, hn] at key

private lemma disjoint_even_odd : Disjoint evenSet oddSet := by
  rw [Set.disjoint_left]
  intro x hxE hxO
  simp only [evenSet, oddSet, Set.mem_iUnion] at hxE hxO
  obtain ⟨k, hk, hkx⟩ := hxE
  obtain ⟨m, hm, hmx⟩ := hxO
  have hkm := eq_of_mem_cyl hkx hmx
  subst hkm
  obtain ⟨r, hr⟩ := hk
  obtain ⟨s, hs⟩ := hm
  omega

private lemma tendsto_thr (f : ℕ → ℕ) (hf : Tendsto f atTop atTop) :
    Tendsto (fun N => thr (some (f N))) atTop (nhds (thr none)) := by
  rw [tendsto_subtype_rng, tendsto_pi_nhds]
  intro i
  refine Tendsto.congr' ?_ tendsto_const_nhds
  filter_upwards [hf.eventually_ge_atTop (i : ℕ)] with N hN
  show ULift.up (coord none i) = ULift.up (coord (some (f N)) i)
  simp [coord, not_lt.2 hN]

private lemma thr_mem_even (N : ℕ) : thr (some (2 * N)) ∈ evenSet :=
  Set.mem_iUnion₂.2 ⟨2 * N, even_two_mul N, rfl⟩

private lemma not_isExtremallyDisconnected_limit : ¬ IsExtremallyDisconnected famSeq.Limit := by
  intro h
  obtain ⟨_, hext⟩ := h
  have hcl : IsOpen (closure evenSet) := hext.open_closure _ isOpen_evenSet
  have hinf : thr none ∈ closure evenSet :=
    mem_closure_of_tendsto
      (tendsto_thr (fun N => 2 * N) (tendsto_atTop_atTop.2 fun b => ⟨b, fun a ha => by omega⟩))
      (Eventually.of_forall fun N => thr_mem_even N)
  have hev : ∀ᶠ M in atTop, thr (some M) ∈ closure evenSet :=
    (tendsto_thr (fun N => N) tendsto_id).eventually (hcl.mem_nhds hinf)
  obtain ⟨M0, hM0⟩ := eventually_atTop.1 hev
  have hmem : thr (some (2 * M0 + 1)) ∈ closure evenSet := hM0 (2 * M0 + 1) (by omega)
  have hO : thr (some (2 * M0 + 1)) ∈ oddSet :=
    Set.mem_iUnion₂.2 ⟨2 * M0 + 1, ⟨M0, rfl⟩, rfl⟩
  have hdis : Disjoint (closure evenSet) oddSet := disjoint_even_odd.closure_left isOpen_oddSet
  exact Set.disjoint_left.1 hdis hmem hO

private lemma famType_isExtremallyDisconnected (i : ℕ+) : IsExtremallyDisconnected (famType.{u} i) :=
  ⟨inferInstance, ⟨fun _ _ => isOpen_discrete _⟩⟩

/-- Engelking 6.2.D.ext-disc-limit. The limit of an inverse sequence of extremally disconnected spaces
need not be extremally disconnected: there is an inverse sequence of extremally disconnected spaces
whose limit is not extremally disconnected. -/
theorem exists_inverseSequence_limit_not_isExtremallyDisconnected :
    ∃ (X : ℕ+ → Type u) (_ : ∀ i, TopologicalSpace (X i)) (S : InverseSequence X),
      (∀ i, IsExtremallyDisconnected (X i)) ∧ ¬ IsExtremallyDisconnected S.Limit :=
  ⟨famType.{u}, fun i => famTop i, famSeq, famType_isExtremallyDisconnected,
    not_isExtremallyDisconnected_limit⟩

end Engelking
